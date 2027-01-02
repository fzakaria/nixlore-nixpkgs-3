From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_voxtype:_1.1.1_=E2=86=92_2.0.0?=
Date: Sat, 02 Jan 2027 07:40:31 +0000
Message-ID: <610094.c8301969852@nixpkgs.nixlore.dev>
In-Reply-To: <610094@nixpkgs.nixlore.dev>
References: <610094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610094#issuecomment-8301969852
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build on the PR head fails in vendor staging before `postPatch` runs:
```
patching file Cargo.toml
Hunk #1 FAILED at 331.
1 out of 1 hunk FAILED -- saving rejects to file Cargo.toml.rej
error: Cannot build '/nix/store/5a7k2rifhhrfkgyjqs9c2cx03y4fxkp5-voxtype-2.0.0-vendor-staging.drv'.
       Reason: builder failed with exit code 1.
```
[openvino-genai-from-crates-io.patch#L45-L64](https://github.com/ihatemicroslop/nixpkgs/blob/f50dc77592efc78a14e0066791cdfcc7fa7c9b70/pkgs/by-name/vo/voxtype/openvino-genai-from-crates-io.patch#L45-L64) expects `inspect_cohere_onnx`, which 2.0.0 removed. Beyond that:
```
test result: FAILED. 4345 passed; 4 failed; 31 ignored; 0 measured; 0 filtered out; finished in 39.28s

thread 'daemon::tests::history_excludes_delivery_destination_before_post_hook_restores_focus' panicked at src/daemon.rs:12564:67:
called `Result::unwrap()` on an `Err` value: CannotFindBinaryPath
thread 'meeting::announce::tests::fetch_keeps_only_a_clip_with_the_pinned_sha' panicked at src/meeting/announce/tests.rs:290:5:
cannot run curl: No such file or directory (os error 2)
thread 'meeting::waveform::tests::a_meeting_folder_gives_both_tracks_and_caches_them' panicked at src/meeting/waveform.rs:369:63:
called `Result::unwrap()` on an `Err` value: Decode { path: "/build/.tmp8ipc9C/mic.wav", message: "/build/.tmpN2dJqN/ffmpeg: exec: line 3: python3: not found" }
test result: FAILED. 1 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
thread 'tray_waits_for_late_watcher' panicked at tests/tray_protocol.rs:111:10:
called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
```
Release linking with the crate's fat LTO crashes rustc:
```
double free or corruption (out)

thread 'main' (4429) panicked at cargo-auditable/src/rustc_wrapper.rs:34:10:
rustc was terminated by a deadly signal
error: could not compile `voxtype` (bin "voxtype")
```
`voxtype-vulkan`, `voxtype-onnx` and `voxtype-hip` pass features 2.0.0 removed:
```
error: the package 'voxtype' does not contain these features: dolphin, moonshine, omnilingual, paraformer, parakeet-load-dynamic, sensevoice
```
No man pages are installed (`installManPage` expects `voxtype-*/out/man/*`, OUT_DIR is `voxtype/<hash>/out/man`), `voxtype doctor` reports `! Vulkan runtime (libvulkan.so.1) not detected; GPU acceleration falls back to CPU`, and the PR body is copy-pasted from the openvino-genai PR.
