From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] security.acme: require networking for client, remove loop without fallbackHost
Date: Tue, 06 Sep 2016 15:54:11 +0000
Message-ID: <18366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18366
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Two changes:
##### require networking

The acme client requires networking to request a certificate.
This could probably be improved since the acme client only needs connectivity when there is no valid certificate present:
- acme-check.service
  - need no networking
  - check if certificate is valid
    - if yes, succeed
    - if no, enter failed state
  - has `OnFailure` set to acme-renew.service
- acme-renew.service
  - needs networking
  - request certificate just like it does at the moment
##### remove loop

When `acmeFallbackHost` was not set it defaulted to 0.0.0.0 causing a request loop
This removes the fallback section from the nginx config if no `acmeFallbackHost` is set.

Was there a reason to implement it this way that I'm missing? 

CC maintainers: @globin @fpletz @abbradar 
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18366
base-commit: 98102ebd92ab52e198271dce02515023baa7d6d5
