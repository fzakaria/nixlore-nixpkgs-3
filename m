From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thunderbird doesn't start with grsecurity enabled
Date: Sun, 09 Oct 2016 19:39:26 +0000
Message-ID: <19403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19403
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When grsecurity is enabled with `security.grsecurity.enable = true;` thunderbird fails to start: 

```
$ thunderbird
out of memory
Assertion failure: [unhandlable oom] OOM in createJitRuntime, at /tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/mozilla/js/src/jscntxt.cpp:1228
[1]    15386 segmentation fault  thunderbird
```

An extract from `strace -f -ff  -e mmap,munmap,mprotect,open thunderbird`:

```
[pid  1712] mmap(NULL, 65536, PROT_READ|PROT_WRITE|PROT_EXEC, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = -1 EPERM (Operation not permitted)
out of memory
Assertion failure: [unhandlable oom] OOM in createJitRuntime, at /tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/mozilla/js/src/jscntxt.cpp:1228
[pid  1712] --- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=NULL} ---
```
### Steps to reproduce
- rebuild with `security.grsecurity.enable = true;`  and reboot
- launch thunderbird
## Technical details
- System: 16.09.695.45b2a6d (Flounder)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 16.09.695.45b2a6d
- Thunderbird 45.3.0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19403
