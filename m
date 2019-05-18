From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jellyfin: add bundled libraries to LD_LIBRARY_PATH
Date: Sat, 18 May 2019 10:27:30 +0000
Message-ID: <61668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61668
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Jellyfin uses the Skia library to do some image processing.
- Jellyfin bundles the library.

Without this, we have this error:
```
[10:51:42] [INF] Skia not available. Will fallback to NullIMageEncoder. {0}
System.DllNotFoundException: Unable to load shared library 'libSkiaSharp' or one of its dependencies. In order to help diagnose loading problems, consider setting the LD_DEBUG environment variable: liblibSkiaSharp: cannot open shared >
   at SkiaSharp.SkiaApi.sk_color_premultiply(SKColor color)
   at SkiaSharp.SKPMColor.PreMultiply(SKColor color)
   at Jellyfin.Drawing.Skia.SkiaEncoder.LogVersion()
   at Jellyfin.Server.Program.GetImageEncoder(IFileSystem fileSystem, IApplicationPaths appPaths, ILocalizationManager localizationManager)
```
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61668
base-commit: 43aa2e30c3da3b9167e09dfbd4fdf669855dae8e
