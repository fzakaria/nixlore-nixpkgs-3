From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] matrix-synapse service: Make url_preview_enabled optional
Date: Mon, 21 Nov 2016 16:07:27 +0000
Message-ID: <20609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20609
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I wanted to enable URL previews for `matrix-synapse`.

Previously, it was possible to set `url_preview_enabled: true` using `extraConfig`, but the configuration would not be applied because `synapse` complains that `lxml` is missing.

So `lxml` has been added to `propagatedBuildInputs`, and there are config options for `url_preview_enabled`, `url_preview_ip_range_blacklist`, `url_preview_ip_range_whitelist` and `url_preview_url_blacklist`.

This change should be completely transparent to existing users since `url_preview_enabled` defaults to `false` (like it was before).

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20609
base-commit: b8019981a6608020db71b34b174c96bcfa369e3d
