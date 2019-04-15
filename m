From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtermkey: 0.20 -> 0.22
Date: Mon, 15 Apr 2019 13:30:58 +0000
Message-ID: <59570.c483252289@nixpkgs.nixlore.dev>
In-Reply-To: <59570@nixpkgs.nixlore.dev>
References: <59570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59570#issuecomment-483252289
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [gef](https://github.com/hugsy/gef) it crashes in this line due to an invalid pointer de-reference (0xffffffffffffffff) on this line:

https://github.com/neovim/neovim/blob/3441423481b7b2e7f127555633b62220aeca500b/src/nvim/tui/tui.c#L2000
```
gef➤  context
[ Legend: Modified register | Code | Heap | Stack | String ]
──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── registers ────
$rax   : 0x7f
$rbx   : 0xffffffffffffffff
$rcx   : 0x45
$rdx   : 0x0
$rsp   : 0x00007fffee9e5d30  →  0x00007fffedc03090  →  0x00007fffedc2e000  →  0x00000108ffffffff
$rbp   : 0x000000000070e532  →  0xe53200000000007f
$rsi   : 0xffffffffffffffff
$rdi   : 0x000000000070e532  →  0xe53200000000007f
$rip   : 0x0000000000573e7a  →  <tui_tk_ti_getstr+154> test al, al
$r8    : 0x2066f
$r9    : 0x6
$r10   : 0x73
$r11   : 0x2
$r12   : 0x00007fffee9e5ee9  →  0x790063645f79656b ("key_dc"?)
$r13   : 0x0
$r14   : 0xffffffffffffffff
$r15   : 0xe
$eflags: [zero carry PARITY adjust sign trap INTERRUPT direction overflow RESUME virtualx86 identification]
$cs: 0x0033 $ss: 0x002b $ds: 0x0000 $es: 0x0000 $fs: 0x0000 $gs: 0x0000
──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── stack ────
0x00007fffee9e5d30│+0x0000: 0x00007fffedc03090  →  0x00007fffedc2e000  →  0x00000108ffffffff     ← $rsp
0x00007fffee9e5d38│+0x0008: 0x00007fffee9e5ee9  →  0x790063645f79656b ("key_dc"?)
0x00007fffee9e5d40│+0x0010: 0x00007fffedc38140  →  0x00007fffedc50600  →  "xterm|xterm terminal emulator (X Window System)"
0x00007fffee9e5d48│+0x0018: 0x0000000000000000
0x00007fffee9e5d50│+0x0020: 0x0000000000000002
0x00007fffee9e5d58│+0x0028: 0x00007ffff787e963  →  <tigetstr_sp+243> test eax, eax
0x00007fffee9e5d60│+0x0030: 0x0000000f00bf0000
0x00007fffee9e5d68│+0x0038: 0x00007fffedc03090  →  0x00007fffedc2e000  →  0x00000108ffffffff
────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── code:x86:64 ────
     0x573e6f <tui_tk_ti_getstr+143> mov    rsi, rbx
     0x573e72 <tui_tk_ti_getstr+146> mov    rdi, rbp
     0x573e75 <tui_tk_ti_getstr+149> call   0x4f4910 <strequal>
 →   0x573e7a <tui_tk_ti_getstr+154> test   al, al
     0x573e7c <tui_tk_ti_getstr+156> je     0x573e2b <tui_tk_ti_getstr+75>
     0x573e7e <tui_tk_ti_getstr+158> cmp    BYTE PTR [rbp+0x0], 0x7f
     0x573e82 <tui_tk_ti_getstr+162> lea    rbx, [rip+0xe2b66]        # 0x6569ef
     0x573e89 <tui_tk_ti_getstr+169> lea    rax, [rip+0xf49e3]        # 0x668873
     0x573e90 <tui_tk_ti_getstr+176> cmovne rbx, rax
────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── threads ────
[#0] Id 1, Name: "nvim", stopped, reason: SIGSEGV
[#1] Id 2, Name: "nvim", stopped, reason: SIGSEGV
──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── trace ────
[#0] 0x573e7a → tui_tk_ti_getstr()
[#1] 0x7ffff7f35394 → try_load_terminfo_key()
[#2] 0x7ffff7f356bf → start_driver()
[#3] 0x7ffff7f31e16 → termkey_start()
[#4] 0x579ca8 → term_input_init()
[#5] 0x579e23 → tui_main()
[#6] 0x7ffff7f7def7 → start_thread()
[#7] 0x7ffff799f22f → clone()
```
