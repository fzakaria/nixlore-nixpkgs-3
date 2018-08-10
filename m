From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] plasma/xfce/enlightenment: improve detection of application mime types for apps that use GIO (firefox)
Date: Fri, 10 Aug 2018 10:13:57 +0000
Message-ID: <44866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44866
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
One the trail of https://github.com/NixOS/nixpkgs/issues/44849 (related https://github.com/NixOS/nixpkgs/issues/11355), I discovered that apps that use GIO use a slightly different (and possibly not standards compliant) way of finding mime types for applications.

One thing that came up was the presence of `share/applications/mimeinfo.cache`, and lo and behold, this is not present using my DE.

A bit of further tracking revealed that we *do* populate this using `update-desktop-database`, but only if it *happens* to be present on the path (see https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/system-path.nix#L147).

Adding this to `environment.systemPackages` for plasma results in firefox now having file associations! They're still wrong (it opens pdfs in evince rather than okular, which is what `xdg-open` says it should use), but that's for another day.

I added `desktop-file-utils` to the DEs that appear to be doing the same thing with `shared-mime-info` -  I wasn't brave enough to touch the others.

Separately, I'd like to talk about whether `system-path.nix` is doing the right thing. It feels quite fragile to just be relying on the presence of these executables, and I don't know what would be lost by always running them (and referring to the packages directly). There's also the issue that `mimeinfo.cache` is missing from my *profile*'s `share/applications`, and I'm not sure what should be responsible for building that.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44866
base-commit: fdfa977336961a3702ccdc56c5ab476222a18805
