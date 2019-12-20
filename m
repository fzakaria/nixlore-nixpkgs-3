From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ungoogled-chromium: init at 81.0.4044.92-2
Date: Fri, 20 Dec 2019 06:45:56 +0000
Message-ID: <76082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76082
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Adds support for the [ungoogled-chromium](https://github.com/Eloston/ungoogled-chromium) patch set to the nixpkgs chromium derivation. Requested in https://github.com/NixOS/nixpkgs/issues/53579.

> ungoogled-chromium is Google Chromium, sans dependency on Google web services. It also features some tweaks to enhance privacy, control, and transparency (almost all of which require manual activation or enabling). ungoogled-chromium retains the default Chromium experience as closely as possible.

- Applies the full patch set (except for Widevine removal, which is covered by an existing patch)
- Runs all ungoogled-chromium patching utilities, including binary pruning and domain substitution.
- Applies the GN flags from ungoogled-chromium. Unforunately they are duplicated in the chromium nix expression. An alternative would be to parse them out of the flags.gn file in the ungoogled-chromium repo. That would still involve some tweaking and deduping though. I'm interested in feedback as to whether it's worth doing this.
- Supports multiple versions of chromium with the `ungoogled-src.nix` file, which maps a chromium version to a ungoogled-chromium revision (although it's not able to be auto-updated like `upstream-info.nix`).
- Tested 79.0.3945.79 on NixOS 19.09. Everything works ok for me, including WebGL acceleration.

The patch set can be enabled with the following nixpkgs config:
```
chromium = {
     ungoogled = true;
};
```
I'm very interested in feedback!

Prior work: https://github.com/NixOS/nixpkgs/pull/51195.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions (Gentoo)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @bendlas @ivan @thefloweringash

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76082
base-commit: 180ae3d371b5248d6122625758f811796c84207f
