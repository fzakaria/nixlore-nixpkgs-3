From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dotnet-runtime{,_2}: init at 3 and 2.2.7
Date: Tue, 24 Sep 2019 21:02:27 +0000
Message-ID: <69382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69382
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://devblogs.microsoft.com/dotnet/announcing-net-core-3-0/

noticed there was a `dotnet-sdk` package, but not a runtime package (way smaller size foot-print). So, this is to remedy that issue.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

```
# sdk size
$ nix path-info -Sh ./result
/nix/store/89di93ibgvdzykyj4g5xmc4f9i5v6k0k-dotnet-sdk-2.2.401   770.9M
# runtimes
$ nix path-info -Sh ./result
/nix/store/jckkgjkkaacaz21yl5aap2x80xxrnr4z-dotnet-runtime-2.2.7         391.0M
$ nix path-info -Sh ./result
/nix/store/303pc0ibq8k4i837ka56zl7lwhxkh2cm-dotnet-runtime-3.0.0         393.8M
```
```
[2 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/69382
2 package were build:
dotnet-runtime dotnet-runtime_2
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69382
base-commit: 55bed3d06299e0b4319a735b9f22f341321b1e6f
