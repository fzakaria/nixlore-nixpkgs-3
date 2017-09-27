From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim-plugins: add `overrideAttrs` support for `buildVimPluginFrom2Nix`
Date: Wed, 27 Sep 2017 19:42:52 +0000
Message-ID: <29871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29871
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some days ago I packaged `xptemplate` for VIM.
However according to the docs the recommended approach to use custom snippets is to copy them into the `personal/` directory (https://github.com/drmingdrmer/xptemplate#extend-xptemplate-write-new-snippets)

The easiest approach is to override the plugin and add a `postInstall` script, however until now it wasn't possible to override VIM plugins.

I confirmed the change using the following expressions for a test VM:
``` nix
{
  vim = { pkgs, ... }: {
    environment.systemPackages = let
      vim = with pkgs; vim_configurable.customize {
        name = "xptemplatetest";
        vimrcConfig.vam.knownPlugins = vimPlugins;
        vimrcConfig.vam.pluginDictionaries = [
          { name = "xptemplate"; }
        ];
      };
    in [ vim ];

    nixpkgs.config.packageOverrides = super: {
      vimPlugins = super.vimPlugins // {
        xptemplate = super.vimPlugins.xptemplate.overrideAttrs(_: {
          postInstall = ''
            cp -R ${../nixos-config/apps/vim-snippets} $out/share/vim-plugins/xptemplate/personal/ftplugin
          '';
        });
      };
    };

    users.extraUsers.vm = {
      isNormalUser = true;
      password = "vm";
    };
  };
}
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29871
base-commit: 48eb294837dfe8f7af855935c5fa7e7898d43442
