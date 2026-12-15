From: "BedHedd" <BedHedd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: legcord: venmic build causes screensharing to crash
Date: Tue, 15 Dec 2026 22:12:48 +0000
Message-ID: <602976.c7751560809@nixpkgs.nixlore.dev>
In-Reply-To: <602976@nixpkgs.nixlore.dev>
References: <602976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602976#issuecomment-7751560809
X-GitHub-Login: BedHedd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


if you want to read the summary of the pi session I have documented here
<blockquote>

## Question

Legcord kept crashing whenever screensharing (11 coredumps in ~20 min,
2026-12-13 21:38–21:56). Working theory: KDE screenshare permission wasn't
granted at startup. Reality: portal stack was fine
(`plasma-xdg-desktop-portal-kde` running; ScreenCast prompts fresh each time
— there are no persistent grants to lose anyway). The crash is a broken ELF
shipped by nixpkgs' legcord package.

Verbatim error — the grep anchors (full context in the appendix):
```
systemd-coredump[30514]: Process 30261 (electron) of user 1000 dumped core.
Signal: 11 (SEGV) si_code: SEGV_ACCERR
legcord[30261]: trying to import /nix/store/03ahly...-legcord-1.3.1/share/lib/legcord/resources/app.asar/dist/venmic-x64.node
```
(the `trying to import` line is the app's last log entry before the
segfault — 4 s before the core dump)

Environment baseline (2026-12-13):

- Host: HT-RL06-PC, NixOS 26.11.20261117.0490633 (Zokor)
- legcord 1.3.1 (nixpkgs `pkgs/by-name/le/legcord`), electron-unwrapped
  44.11.3 (45.3.2 also affected — see repro below)
- patchelf 0.15.2 (the corrupting agent), `@vencord/venmic` prebuilt
  npm 7.1.0
- Control case: vesktop 1.6.9 — its venmic has INIT=0x147430 and
  screenshares fine on the same machine

## Investigation

All 11 crashes have an identical signature (see **Relevant traces** below;
full unelided trace in Appendix A). Reading it bottom-up: Electron's main
loop dispatches a JS callback, Node's `binding::DLOpen` (i.e. `require()`
of a `.node` file) calls `dlopen()` on venmic, the dynamic linker runs the
module's ELF init code, and frame #0 is the fault itself — RIP == si_addr ==
module+0x2cc, `_init`. The crash is *inside dlopen of the venmic addon* —
Legcord's PipeWire screenshare-audio module. Trigger:
`plugins/screenshare/plugin.js` calls
`window.legcord.screenshare.venmicList()` unconditionally on Linux when the
screenshare picker opens (`getSources` handler) → main process `require()`s
`app.asar.unpacked/dist/venmic-x64.node` → segfault. So **any** screenshare
attempt kills the app; settings toggles can't avoid it (venmic failure is
handled gracefully only if the module fails to *load*, and a segfault isn't
catchable).

Isolated repro (no legcord needed):
```bash
ELECTRON_RUN_AS_NODE=1 electron -e 'require(".../app.asar.unpacked/dist/venmic-x64.node")'
# → SIGSEGV under both electron-unwrapped 44.11.3 and 45.3.2
```
gdb: RIP = module+0x2cc, disassembling there decodes *zeros* (`add %al,(%rax)`
repeated = 0x00 bytes; the write faults on the read-only code page →
SEGV_ACCERR). The ELF structure is fine — `readelf -l` shows the first
PT_LOAD is R E and covers 0x2cc — but the *bytes* of `_init` are wiped.

Root cause: the nixpkgs legcord package runs `autoPatchelf ./dist` in
buildPhase (plus the global fixup-phase `autoPatchelfHook`) over the prebuilt
`@vencord/venmic` addon. Both go through **patchelf 0.15.2**, and its rpath
rewrite zeroes whatever sits at DT_INIT when `_init` lives in the **first
page of the R+X segment** (this venmic is built noseparate-code, INIT=0x2cc):
```
pristine npm 7.1.0 @0x2cc:  f3 0f 1e fa 48 83 ec 08 ...   (endbr64; sub rsp,8; ...)
nixpkgs copy   @0x2cc:     00 00 00 00 24 00 00 00 ...   (wiped)
```
Confirmed by hand-patching a pristine copy: `patchelf --set-rpath` *and*
`--add-rpath`, short or long, all zero 0x2cc. Conversely the pristine
prebuilt loads fine under electron with
`LD_LIBRARY_PATH=pipewire:libpulse:gcc-lib:libgcc` (PatchBay constructs,
lists PipeWire nodes). `koffi.node` in the same package survives because its
layout puts `_init` at 0x6a000 (outside the first page); vesktop 1.6.9's
venmic likewise has INIT=0x147430 — which is why vesktop screenshares fine
while legcord crashes. Still broken on nixpkgs master as of today (legcord
1.3.1 + autoPatchelf + patchelf 0.15.2), so a flake update won't fix it.

## Relevant traces

The crash moment — journal, last app log entries (verbatim, Appendix C):
```
21:56:36 legcord[30261]: WebRTC Capturer detected, using native window picker.
21:56:36 legcord[30261]: trying to import .../app.asar/dist/venmic-x64.node
21:56:41 systemd-coredump[30514]: Process 30261 (electron) of user 1000 dumped core.
```
Coredump signature, main thread (PID 30261). The decisive frames,
annotated; elided ranges marked — **full 63-frame trace in Appendix A**:
```
Stack trace of thread 30261 (electron):
#0  _init (venmic-x64.node + 0x2cc)                             ← the crash: RIP == si_addr
#1  _dl_init (ld-linux-x86-64.so.2 + 0x653d)
#3  dl_open_worker (ld-linux-x86-64.so.2 + 0xdc99)
#5  _dl_open (ld-linux-x86-64.so.2 + 0xe0ea)
#6  dlopen_doit (libc.so.6 + 0x9b6d4)
#10 dlopen@GLIBC_2.2.5 (libc.so.6 + 0x9b79b)                    ← venmic being loaded
#11 n/a (electron + 0x3d656d1)
#12 node::Environment::TryLoadAddon(...)                        ← require() of the .node file
#13 node::binding::DLOpen(...)
#14–#32  V8/builtin frames omitted (JS require chain)           ← elided, Appendix A
#33 node::InternalMakeCallback(...)                             ← JS callback dispatch
#48 g_main_context_dispatch_unlocked (libglib-2.0.so.0)          ← GLib main loop
#51 n/a (electron + 0x91d301e)                                  ← Electron main loop
#60 __libc_start_call_main (libc.so.6)
#62 _start (electron)
```
A stack reads bottom-up for causality: main loop → JS callback →
`require()` → `dlopen()` → ELF init → fault. The other 41 threads are
Chromium idle workers (verified: none of their stacks reference
venmic/pipewire/libpulse — Appendix B).

## Resolution

New feature module `modules/home/legcord.nix` (follows the vesktop/strawberry
pattern); wired into `homeFeatures` for bedhedd and developedd (direct
`home.packages` entries removed). The override:

- Appends a **plain-file setup hook** to `nativeBuildInputs`
  (`pkgs.writeText`). stdenv sources files in nativeBuildInputs
  (`findInputs`: `-f $pkg` → source), and since it's appended *last* its
  `postFixupHooks+=` entry runs **after** `autoPatchelfPostFixup`
  (runHook order: implicit `postFixup` attr → hooks array; autoPatchelf is
  in the array, hence a plain `postFixup` attr would run *too early* and get
  re-corrupted).
- The hook restores pristine `venmic-{x64,arm64}.node` into
  `$out/.../app.asar.unpacked/dist/` from the build tree's
  `node_modules/@vencord/venmic/prebuilds/...` (those copies are never
  patchelf'd — electron-builder packs the *corrupted* dist copies, and the
  global hook then also clobbers the packed prebuilds copies; the build-tree
  ones are the only survivors).
- venmic's NEEDED (libpipewire, libpulse, libstdc++) can't get a RUNPATH
  (setting one is what corrupts), so the hook injects
  `export LD_LIBRARY_PATH=...` into the shell wrapper before its `exec -a`
  line via `sed -i "/^exec /i ..."`. sed-in-place rather than `wrapProgram`
  because re-wrapping would rename the inner script and change `exec -a "$0"`
  argv0 → WM_Class. A `grep` assertion makes future wrapper-format changes
  fail the build loudly.

Verified end-to-end: standalone `nix-build` of the override produced
`/nix/store/1yccx...-legcord-1.3.1` with `_init` bytes restored
(`f3 0f 1e fa ...`), wrapper patched, and the addon loads + lists 4 PipeWire
nodes under electron. `nix eval .#nixosConfigurations.HT-RL06-PC...` resolves
bedhedd's legcord to that exact path; master-of-cooling/developedd evals too.

**Fix is live on HT-RL06-PC** (checked 2026-12-15): the active profile's
legcord resolves to `/nix/store/1yccxpymj...-legcord-1.3.1`, the wrapper
carries the `LD_LIBRARY_PATH` export, and the installed addon's bytes at
0x2cc are `f3 0f 1e fa` (pristine) — evidence in Appendix E.

Status: `resolved`. Flips to `verified_on_hardware` after one live
screenshare completes without a new coredump (check: `coredumpctl list`
stays empty for legcord).

## All fix options considered

| Option | Verdict |
| --- | --- |
| Restore pristine prebuilds + inject `LD_LIBRARY_PATH` into the wrapper (setup hook appended last) | ✓ **Applied** — works today, no upstream dependency |
| Build venmic from source (napi-rs) in the override | Deferred — the *correct* long-term fix, but heavy (napi build in nixpkgs); this is what to propose upstream |
| Grant/repair KDE portal permissions (original theory) | ✗ Not the bug — portal stack was fine; no persistent ScreenCast grants exist to lose |
| Wait for a nixpkgs fix / flake update | ✗ Still broken on nixpkgs master as of 2026-12-13 (legcord 1.3.1 + autoPatchelf + patchelf 0.15.2) |
| Give venmic a RUNPATH the normal NixOS way (patchelf) | ✗ Any rpath rewrite is what zeroes `_init` — confirmed by hand-patching (`--set-rpath` and `--add-rpath` both wipe 0x2cc) |
| Plain `postFixup` attr for the restore step | ✗ Implicit attrs run before the hooks array → restore happens *before* autoPatchelf, gets re-corrupted |
| `wrapProgram` for the env var | ✗ Re-wrapping renames the inner script, breaks `exec -a "$0"` argv0 → WM_Class |
| Switch to vesktop | ✗ Only works by accident (its venmic INIT=0x147430 is outside the first page); different app, not a fix |

## Gotchas

- **New files must be `git add`ed before flake eval works** — flakes only see
  tracked files; `attribute 'legcord' missing` until staged.
- Applying: `sudo nixos-rebuild switch --flake .#HT-RL06-PC`. The dist file
  loaded at runtime is `app.asar.unpacked/dist/venmic-x64.node` (asar marks
  `**/*.node` unpacked, so only that file matters).
- Upstream venmic has an exit-teardown race (its PipeWire listener thread
  crashes in its logger during process teardown). Quitting while an
  audio-screenshare is still live may occasionally core-dump at exit —
  cosmetic, no data loss, goes away when streams end first (`venmicStop`).
- Worth filing upstream: nixpkgs `pkgs/by-name/le/legcord` — one-line repro
  `ELECTRON_RUN_AS_NODE=1 electron -e 'require("<venmic-x64.node>")'` →
  SIGSEGV. Fix options there: build venmic from source (napi-rs) or replace
  autoPatchelf on it with the restore+LD_LIBRARY_PATH trick used here.
- The ~12 coredumps (~400 MB) from the incident age out on their own.

## Appendix: raw log evidence

### A. Full main-thread stack — `coredumpctl info 30261 --no-pager`

Coredump metadata (verbatim; IDs kept as logged):
```
           PID: 30261 (electron)
           TID: 30261 (electron)
           UID: 1000 (bedhedd)
           GID: 100 (users)
        Signal: 11 (SEGV) si_code: SEGV_ACCERR
     Timestamp: Sun 2026-12-13 21:56:36 CST
  Command Line: $'/nix/store/z438ak0xcpjrx6mlfqh2iqx85pf3ibwi-electron-unwrapped-44.11.3/libexec/electron/electron /nix/store/03ahlyfm20n2scw5ny9dln7kagikzlds-legcord-1.3.1/share/lib/legcord/resources/app.asar'
    Executable: /nix/store/z438ak0xcpjrx6mlfqh2iqx85pf3ibwi-electron-unwrapped-44.11.3/libexec/electron/electron
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-legcord-30261.scope
          Unit: user@1000.service
     User Unit: app-legcord-30261.scope
          Slice: user-1000.slice
     Owner UID: 1000 (bedhedd)
       Boot ID: e32bf6c440b940c3be67d7b80d20ca06
    Machine ID: e60f70154c9f4c7182b812622f23b3fe
      Hostname: HT-RL06-PC
       Storage: /var/lib/systemd/coredump/core.electron.1000.e32bf6c440b940c3be67d7b80d20ca06.30261.1797220596000000.zst (present)
  Size on Disk: 33.6M
       Message: Process 30261 (electron) of user 1000 dumped core.
```
(~107 "Module … without build-id" lines omitted — pre-crash module
inventory: nvidia/EGL/codec/NSS libs. venmic appears in no module line;
it was still being mapped when it faulted. `libpulse.so.0` and
`libpulsecommon-17.0.so` are present — the host app's audio, not venmic's.)

The complete main-thread stack, unelided (the crashed trace — never trim
this):
```
Stack trace of thread 30261:
#0  0x00007c358cb6d2cc _init (venmic-x64.node + 0x2cc)
#1  0x00007c36b9d5853d _dl_init (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x653d)
#2  0x00007c36b9d5453f _dl_catch_exception (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x253f)
#3  0x00007c36b9d5fc99 dl_open_worker (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0xdc99)
#4  0x00007c36b9d54489 _dl_catch_exception (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x2489)
#5  0x00007c36b9d600ea _dl_open (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0xe0ea)
#6  0x00007c36b7c9b6d4 dlopen_doit (libc.so.6 + 0x9b6d4)
#7  0x00007c36b9d54489 _dl_catch_exception (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x2489)
#8  0x00007c36b9d545e9 _dl_catch_error (/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x25e9)
#9  0x00007c36b7c9b123 _dlerror_run (libc.so.6 + 0x9b123)
#10 0x00007c36b7c9b79b dlopen@GLIBC_2.2.5 (libc.so.6 + 0x9b79b)
#11 0x0000592015b566d1 n/a (electron + 0x3d656d1)
#12 0x0000592015af1935 _ZN4node11Environment12TryLoadAddonEPKciRKNSt4__Cr8functionIFbPNS_7binding4DLibEEEE (electron + 0x3d00935)
#13 0x0000592015b51ec7 _ZN4node7binding6DLOpenERKN2v820FunctionCallbackInfoINS1_5ValueEEE (electron + 0x3d60ec7)
#14 0x0000592015299bd4 n/a (electron + 0x34a8bd4)
#15 0x0000592015298001 n/a (electron + 0x34a7001)
#16 0x0000592015298001 n/a (electron + 0x34a7001)
#17 0x0000592015298001 n/a (electron + 0x34a7001)
#18 0x00005920752f2098 n/a (n/a + 0x0)
#19 0x00005920752eff30 n/a (n/a + 0x0)
#20 0x00005920752f0cb6 n/a (n/a + 0x0)
#21 0x0000592015298001 n/a (electron + 0x34a7001)
#22 0x00005920752f1812 n/a (n/a + 0x0)
#23 0x0000592015298001 n/a (electron + 0x34a7001)
#24 0x0000592015298001 n/a (electron + 0x34a7001)
#25 0x0000592015298001 n/a (electron + 0x34a7001)
#26 0x00005920755f8a88 n/a (n/a + 0x0)
#27 0x0000592075313e98 n/a (n/a + 0x0)
#28 0x0000592015294c1c n/a (electron + 0x34a3c1c)
#29 0x000059201529496b n/a (electron + 0x34a396b)
#30 0x0000592017c703be n/a (electron + 0x5e7f3be)
#31 0x0000592017c6f357 n/a (electron + 0x5e7e357)
#32 0x0000592017b2de56 _ZN2v88Function4CallEPNS_7IsolateENS_5LocalINS_7ContextEEENS3_INS_5ValueEEEiPS7_ (electron + 0x5d3ce56)
#33 0x0000592015a4ff44 _ZN4node20InternalMakeCallbackEPNS_11EnvironmentEN2v85LocalINS2_6ObjectEEES5_NS3_INS2_8FunctionEEEiPNS3_INS2_5ValueEEENS_13async_contextES9_ (electron + 0x3c5ef44)
#34 0x0000592015a50497 _ZN4node20InternalMakeCallbackEPN2v87IsolateENS0_5LocalINS0_6ObjectEEENS3_INS0_8FunctionEEEiPNS3_INS0_5ValueEEENS_13async_contextES9_ (electron + 0x3c5f497)
#35 0x0000592015963ea4 n/a (electron + 0x3b72ea4)
#36 0x0000592015830fa3 n/a (electron + 0x3a3ffa3)
#37 0x000059201582f872 n/a (electron + 0x3a3e872)
#38 0x000059201a99f6ce n/a (electron + 0x8bae6ce)
#39 0x00005920158309db n/a (electron + 0x3a3f9db)
#40 0x000059201b43864a n/a (electron + 0x964764a)
#41 0x000059201b43f8d7 n/a (electron + 0x964e8d7)
#42 0x000059201b43a62c n/a (electron + 0x964962c)
#43 0x000059201ba20d04 n/a (electron + 0x9c2fd04)
#44 0x000059201ba21245 n/a (electron + 0x9c30245)
#45 0x000059201af291bb n/a (electron + 0x91381bb)
#46 0x000059201af4ae8c n/a (electron + 0x9159e8c)
#47 0x000059201afc353b n/a (electron + 0x91d253b)
#48 0x00007c36b96f86b4 g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x666b4)
#49 0x00007c36b96fc068 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6a068)
#50 0x00007c36b96fc91f g_main_context_iteration (libglib-2.0.so.0 + 0x6a91f)
#51 0x000059201afc401e n/a (electron + 0x91d301e)
#52 0x000059201af4b9e3 n/a (electron + 0x915a9e3)
#53 0x000059201af0d2d0 n/a (electron + 0x911c2d0)
#54 0x0000592019272e2e n/a (electron + 0x7481e2e)
#55 0x000059201926e9d8 n/a (electron + 0x747d9d8)
#56 0x00005920160d2c5a n/a (electron + 0x42e1c5a)
#57 0x00005920160d22c8 n/a (electron + 0x42e12c8)
#58 0x00005920160cec27 n/a (electron + 0x42ddc27)
#59 0x00005920156d56b5 n/a (electron + 0x38e46b5)
#60 0x00007c36b7c2b391 __libc_start_call_main (libc.so.6 + 0x2b391)
#61 0x00007c36b7c2b4a8 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b4a8)
#62 0x00005920151c9025 _start (electron + 0x33d8025)
```
Frames #15–#32 are the V8/JS require chain the annotated excerpt elides.
Frames #0–#10 prove the fault is *inside* `dlopen` of venmic (dynamic
linker frames, no venmic code ran); #12–#13 prove it was Node loading an
addon.

### B. Thread inventory — same coredump

42 threads total: 30261 (the crashed main thread, above) plus 41 Chromium
idle workers:
```
30262 30271 30268 30270 30269 30278 30272 30288 30297 30273 30277 30274
30291 30280 30276 30302 30286 30298 30292 30275 30303 30304 30300 30301
30349 30281 30287 30295 30309 30299 30289 30428 30311 30375 30474 30294
30296 30310 30374 30376 30377
```
Their stack bodies are omitted (Chromium worker/idle frames —
`futex_wait`, epoll, etc.). Omission is verified, not assumed: grepping all
41 stacks for `venmic|pipewire|libpulse` returns zero hits, so none of them
participated in or witnessed the fault.

### C. Journal — the crash moment — `journalctl _PID=30261 -o short-iso`

Last app log entries before death (verbatim; startup noise above omitted):
```
2026-12-13T21:56:32-06:00 HT-RL06-PC legcord[30261]:   audioRequested: true
2026-12-13T21:56:36-06:00 HT-RL06-PC legcord[30261]: WebRTC Capturer detected, using native window picker.
2026-12-13T21:56:36-06:00 HT-RL06-PC legcord[30261]: trying to import /nix/store/03ahlyfm20n2scw5ny9dln7kagikzlds-legcord-1.3.1/share/lib/legcord/resources/app.asar/dist/venmic-x64.node
2026-12-13T21:56:41-06:00 HT-RL06-PC systemd-coredump[30514]: Process 30261 (electron) of user 1000 dumped core.
```
Proves the trigger: screenshare picker opens → venmic import attempted →
core dump 4 s later, nothing logged in between.

### D. Incident window — `coredumpctl list`
```
Sun 2026-12-13 21:38:57 CST  22916  1000  100 SIGSEGV present /nix/store/z438ak0...-electron-unwrapped-44.11.3/...  32.3M
Sun 2026-12-13 21:39:24 CST  23990  1000  100 SIGSEGV present /nix/store/z438ak0...-electron-unwrapped-44.11.3/...  35.3M
Sun 2026-12-13 21:39:57 CST  24232  1000  100 SIGSEGV present /nix/store/z438ak0...-electron-unwrapped-44.11.3/...  38.4M
Sun 2026-12-13 21:40:24 CST  24472  1000  100 SIGSEGV present /nix/store/z438ak0...-electron-unwrapped-44.11.3/...    38M
Sun 2026-12-13 21:41:37 CST  24704  1000  100 SIGSEGV present /nix/store/z438ak0...-electron-unwrapped-44.11.3/...  33.3M
Sun 2026-12-13 21:43:27 CST  25247  1000  100 SIGSEGV present /nix/store/z438ak0...-electron-unwrapped-44.11.3/...  32.4M
Sun 2026-12-13 21:44:20 CST  25579  1000  100 SIGSEGV present /nix/store/z438ak0...-electron-unwrapped-44.11.3/...  33.6M
Sun 2026-12-13 21:49:31 CST  26041  1000  100 SIGSEGV present /nix/store/z438ak0...-electron-unwrapped-44.11.3/...  32.7M
Sun 2026-12-13 21:51:27 CST  28199  1000  100 SIGSEGV present /nix/store/z438ak0...-electron-unwrapped-44.11.3/...  33.6M
Sun 2026-12-13 21:53:16 CST  28538  1000  100 SIGSEGV present /nix/store/z438ak0...-electron-unwrapped-44.11.3/...  33.3M
Sun 2026-12-13 21:56:41 CST  30261  1000  100 SIGSEGV present /nix/store/z438ak0...-electron-unwrapped-44.11.3/...  33.6M
Sun 2026-12-13 22:02:03 CST  32601  1000  100 SIGSEGV present /nix/store/z438ak0...-electron-unwrapped-44.11.3/...   3.5M
Sun 2026-12-13 22:02:03 CST  32600  1000  100 SIGSEGV present /nix/store/lq4lxq...-electron-unwrapped-45.3.2/...     3.5M
Sun 2026-12-13 22:06:23 CST  33890  1000  100 SIGSEGV present /nix/store/z438ak0...-electron-unwrapped-44.11.3/...   3.5M
Sun 2026-12-13 22:13:04 CST  34862  1000  100 SIGSEGV present /nix/store/z438ak0...-electron-unwrapped-44.11.3/...   2.3M
```
First 11 = the legcord app crashes (33 MB app coredumps). The four after
22:02 are (inference from size + timestamps + the electron 45.3.2 entry)
the isolated repro crashes from the Investigation — bare electron, no app.

### E. Post-fix verification on the live system (2026-12-15)
```bash
$ readlink -f $(command -v legcord)
/nix/store/1yccxpymjg0g67fj0w1ma4d9azld701w-legcord-1.3.1/bin/legcord
# ^ the exact store path the override produced

$ grep -n LD_LIBRARY_PATH /nix/store/1yccx.../bin/legcord
3:export LD_LIBRARY_PATH="/nix/store/pygxxs9...-pipewire-1.6.11/lib:/nix/store/r645g6...-libpulseaudio-17.0/lib:/nix/store/qk6cz4...-gcc-16.2.0-libgcc/lib:/nix/store/myhwfd...-gcc-16.2.0-lib/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"

$ xxd -s 0x2cc -l 16 .../app.asar.unpacked/dist/venmic-x64.node
000002cc: f30f 1efa 4883 ec08 488b 056d 6c17 0048  ....H...H..ml..H
```
Proves the live install is the fixed build: `_init` starts with
`f3 0f 1e fa` (endbr64) — the pristine bytes — and the wrapper exports the
runtime library path. What is *not* yet proven here: a live screenshare
(see status above).

</blockquote>
