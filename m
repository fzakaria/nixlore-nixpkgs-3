From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gamemode: fix libgamemodeauto error, modernize
Date: Sun, 20 Dec 2026 15:21:57 +0000
Message-ID: <605087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605087
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220152157.K9X5XxMSrPpHPx62toD1ikOMflf4KVv_utiGnUYv1as@z>

Attempt to address https://github.com/NixOS/nixpkgs/issues/389142

Modernized at the same time. Cleanup with pedantix.

Verified by:
``` bash
export NIXPKGS_ALLOW_UNFREE=1
OLD=/nix/store/wbv4yi2cyiq7kxi9hivg373bz8lkdw0h-gamemode-1.8.2
NEW=/nix/store/8r8y7lc1bf90p67i005gkxsyxrsc48fy-gamemode-1.8.2
SLR=~/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper/_v2-entry-point
for gm in $OLD $NEW; do
  echo "=== $gm"
  nix run --impure nixpkgs#steam-run -- $gm/bin/gamemoderun $SLR --verb=waitforexitandrun -- \
  bash -c 'grep -o "libgamemode.*" /proc/$$/maps | sort -u; :' 2>&1 | grep gamemode
done
```
stdout:
```
=== /nix/store/wbv4yi2cyiq7kxi9hivg373bz8lkdw0h-gamemode-1.8.2
gamemodeauto: dlopen failed - libgamemode.so: cannot open shared object file: No such file or directory
gamemodeauto: dlopen failed - libgamemode.so: cannot open shared object file: No such file or directory
gamemodeauto: dlopen failed - libgamemode.so: cannot open shared object file: No such file or directory
libgamemodeauto.so.0.0.0
gamemodeauto: dlopen failed - libgamemode.so: cannot open shared object file: No such file or directory
=== /nix/store/8r8y7lc1bf90p67i005gkxsyxrsc48fy-gamemode-1.8.2
libgamemode.so.0.0.0
libgamemodeauto.so.0.0.0
```
GameMode works without this for me, it just cleans up the output.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605087
base-commit: a241395d20b869902adb95ff064a8eee46c83cea
