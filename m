From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] riot-desktop: rename .desktop file to match app_id
Date: Mon, 19 Aug 2019 10:53:27 +0000
Message-ID: <66899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66899
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes the problem where the app icon would not show under Gnome/Wayland.

See https://honk.sigxcpu.org/con/GTK__and_the_application_id.html for context. In this case the `app_id` is `riot`.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @pacien @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66899
base-commit: a92f71964f154d42cf55cd34dcc247bdfcbc62c7
