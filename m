From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginxMainline: 1.16.0 -> 1.17.2
Date: Tue, 21 May 2019 17:13:56 +0000
Message-ID: <61816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61816
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update nginxMainline to 1.17.0
Changes with nginx 1.17.0:
- Feature: variables support in the "limit_rate" and "limit_rate_after" directives.
- Feature: variables support in the "proxy_upload_rate" and "proxy_download_rate" directives in the stream module.
- Change: minimum supported OpenSSL version is 0.9.8.
- Change: now the postpone filter is always built.
- Bugfix: the "include" directive did not work inside the "if" and "limit_except" blocks.
- Bugfix: in byte ranges processing.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61816
base-commit: f11ce8683e1ffa69e9ee353d99df4ffc9873fab1
