From: "sjourdois" <sjourdois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssh: always enable with-kerberos on darwin
Date: Sun, 09 Oct 2016 10:39:52 +0000
Message-ID: <19387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19387
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

On darwin, /etc/ssh/ssh_config uses GSSAPIAuthentication and GSSAPIDelegateCredential, which is enabled by kerberos optional feature. Enabling this feature by default on darwin makes all packages depending on "openssh" (e.g. git) work on darwin without editing this system file.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19387
base-commit: 4725a092db4f2bb7f30c4e5dc84ddb8be7116be4
