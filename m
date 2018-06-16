From: "plchldr" <plchldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hugo: 0.40.3 -> 0.42.1
Date: Sat, 16 Jun 2018 21:51:46 +0000
Message-ID: <42115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42115
X-GitHub-Login: plchldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
shiny new features

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

There appears to be a new "generate" binary introduced, which just throws
```
panic: runtime error: invalid memory address or nil pointer dereference
[signal SIGSEGV: segmentation violation code=0x1 addr=0x18 pc=0x494fe8]

goroutine 1 [running]:
main.main.func1(0xc420010210, 0xc, 0x0, 0x0, 0x4db400, 0xc4200a2150, 0x20, 0x4b51e0)
	/tmp/nix-build-hugo-0.42.1.drv-0/go/src/github.com/gohugoio/hugo/tpl/tplimpl/embedded/generate/generate.go:43 +0x58
path/filepath.Walk(0xc420010210, 0xc, 0xc42000a0c0, 0x0, 0x0)
	/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-go-1.10.2/share/go/src/path/filepath/path.go:401 +0x6c
main.main()
	/tmp/nix-build-hugo-0.42.1.drv-0/go/src/github.com/gohugoio/hugo/tpl/tplimpl/embedded/generate/generate.go:41 +0x221
```
for me. No clue what to do about that .. hugo itself seems to be working fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42115
base-commit: abdbb38d03be7854f39d57e28e4fdfcac066ff1c
