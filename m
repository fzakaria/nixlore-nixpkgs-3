From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpack: Invoke /run/wrappers/bin/sendmail via execvp
Date: Sun, 16 Sep 2018 11:14:00 +0000
Message-ID: <46736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46736
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calling /run/current-sw/bin/sendmail fails under postfix because
setgid bits are not set. Switching the hardcoded path to an invocation
via execvp should cover both cases, when the sendmail binary is
setgid-wrapped and when it is not.

###### Motivation for this change
mpack can't send mails under a postfix installation, as the setgid bits are missing in postdrop.
```
$ strace -etrace=execve -f mpack -s ethereum-cc.pdf tmp.pdf clemens@endorphin.org                                                          execve("/home/clemens/.nix-profile/bin/mpack", ["mpack", "-s", "ethereum-cc.pdf", "tmp.pdf", "clemens@endorphin.org"], 0x7ffeb53e6220 /* 82 vars */) = 0
strace: Process 36692 attached
[pid 36692] execve("/usr/lib/sendmail", ["sendmail", "-oi", "clemens@endorphin.org"], 0x7ffe0fc75808 /* 82 vars */) = -1 ENOENT (No such file or directory)
[pid 36692] execve("/run/current-system/sw/bin/sendmail", ["sendmail", "-oi", "clemens@endorphin.org"], 0x7ffe0fc75808 /* 82 vars */) = 0
strace: Process 36693 attached
[pid 36693] execve("/nix/store/a9ck93r3rw8frqph73fhgr0mfvs6dzv8-postfix-3.3.1/bin/postdrop", ["/nix/store/a9ck93r3rw8frqph73fhg"..., "-r"], 0x563f5b430220 /* 2 vars */) = 0
postdrop: warning: mail_queue_enter: create file maildrop/528081.36693: Permission denied
postdrop: warning: mail_queue_enter: create file maildrop/528270.36693: Permission denied
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46736
base-commit: 874b045cc891e45f7e391a9fca16aa69b45320ff
