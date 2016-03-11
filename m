From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curl: simplify packaging
Date: Fri, 11 Mar 2016 23:20:40 +0000
Message-ID: <13848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13848
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [ ] Built on platform(s): NixOS / OSX / Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Would something like that make sense ? Previously the curl package was also including scp, which is only available over HTTPS. So if fetchurlBoot didn't have SSL support baked-in it would fail the whole chain.

curlMinimal is for the bootstrap and only includes HTTP(S) and FTP.

curl is now the full experience with all the protocols enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13848
base-commit: 2f398c365f337d48c374dacecec698d982e6592e
