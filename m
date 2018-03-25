From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/acme: Fix letsencrypt test nginx servernames
Date: Sun, 25 Mar 2018 11:25:16 +0000
Message-ID: <37759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37759
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
NixOS test died with: `letsencrypt# [   37.455263] nginx-pre-start[910]: nginx: [emerg] could not build server_names_hash, you should increase server_names_hash_bucket_size: 32`

Apparently, nginx defaults it based on the cpu advertised on the system.

###### Things done
Increased `server_names_hash_bucket_size` to 64 on the letsencrypt host.

I think this is sufficient to fix the issue on 18.03, but something else is also breaking the test on master. This change should be sensible either way.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37759
base-commit: 4d29234b9a283f1c88c5e20c1a59e9c654b30a0c
