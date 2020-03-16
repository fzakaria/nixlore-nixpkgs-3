From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] osu-lazer: Init at 2020.306.0
Date: Mon, 16 Mar 2020 18:02:03 +0000
Message-ID: <82742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82742
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add the [osu-lazer](osu.ppy.sh/) rythm game to nixpkgs

###### Issues that need to be resolved
Since there isn't easy way to package dotnet packages I've been relying on [this](https://github.com/NixOS/nixpkgs/blob/5ea0258458118ce531a0d66c77e2d6179bdce516/pkgs/servers/nosql/eventstore/default.nix) package heavily for reference, but I'm still having some [issues](https://discourse.nixos.org/t/dotnet-package-build-access-to-the-path-homeless-shelter-dotnet-is-denied-error/6181/3?u=skykanin) with restoring packages. I'm still not quite sure what file I should be parsing to retrieve the nuget package dependencies for [osu](https://github.com/ppy/osu/).

- [ ] `create-deps.sh` doesn't properly parse the names of some packages (as a temp fix I've added them manually)
- [ ] running `dotnet list osu.sln package > mypackage-restore.log` and then `./create-deps.sh mypackage-restore.log > deps.nix` creates duplicate nuget package entries in `deps.nix`
- [ ]  `nix-build -A osu-lazer` [complains](https://pastebin.com/8n9kRF8x) about missing packages

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82742
base-commit: d13d819b894dc837c918c4f0626a483d73d7784e
