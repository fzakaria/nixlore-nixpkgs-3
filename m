From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim-addon-nix seems to no longer work with neovim
Date: Fri, 25 Jan 2019 18:16:05 +0000
Message-ID: <54585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54585
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

My `vim.nix` looks like this:
```nix
{ config, pkgs, ... }:
{
  nixpkgs.config.packageOverrides = old: {
    neovim = old.neovim.override {
      vimAlias = true;
      configure = {
        vam = {
          knownPlugins = pkgs.vimPlugins // ({
            solarized8 = pkgs.vimUtils.buildVimPluginFrom2Nix {
              name = "vim-solarized8";
              src = pkgs.fetchgit {
                url = "git://github.com/lifepillar/vim-solarized8";
                rev = "dc6c1dfa6f5c068ba338b8a2e4f88f4b6de4433a";
                sha256 = "1r7hm0v2hck6rpcs2gmj4cc3ziw5bkhvq1ngc84b2pscvpmdqlia";
              };
              dependencies = [];
            };

            matchmaker = pkgs.vimUtils.buildVimPluginFrom2Nix {
              name = "vim-matchmaker";
              src = pkgs.fetchgit {
                url = "git://github.com/qstrahl/vim-matchmaker";
                rev = "f606f58aa1dbc2c948b5277f18e92b41ae82ead5";
                sha256 = "155vpcld1ibmqw1nwjdl0pafwbc5vl2fp4sxfzvzhbbg1g7c21pc";
              };
              dependencies = [];
            };
          });

          # There's a list of available plugins here:
          # https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/vim-plugins/vim-plugin-names
          pluginDictionaries = [
            { name = "ctrlp"; }
            { name = "rust-vim"; }
            { name = "solarized8"; }
            { name = "matchmaker"; }
#            { name = "vim-addon-nix"; }
          ];
        };
        customRC = ''
            " snip...
        '';
      };
    };
  };
}
```
if `vim-addon-nix` is uncommented, the build fails with the following error:
```
building '/nix/store/dfqwlmbhp1dlhkbkinl6ls66mv58dvak-neovim-0.3.4.drv'...
Generating remote plugin manifest
Plugin: vim-pi
Home page: https://bitbucket.org/vimcommunity/vim-pi
Source URL: https://bitbucket.org/vimcommunity/vim-pi/get/master.tar.bz2 (type archive)
name: 'vim-pi'
archive_name: 'vim-pi.tar.gz'
Target: /homeless-shelter/.vim/vim-addons/vim-pi
Error detected while processing function vam#Scripts[22]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[30]..vam#install#Install[7]..vam#install#CompleteRepoData[10]..vam#install#LoadPool[4]..vam#install#Pool[1]..vam#install#LoadKnownRepos[20]..vam#ActivateAddons[59]..vam#ActivateRecursively[30]..vam#install#Install[48]..vam#install#Checkout:
line   14:
E739: Cannot create directory /homeless-shelter: permission denied
Error detected while processing function vam#Scripts[22]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[30]..vam#install#Install[7]..vam#install#CompleteRepoData[10]..vam#install#LoadPool[4]..vam#install#Pool:
line    2:
E117: Unknown function: vam_known_repositories#Pool
E15: Invalid expression: vam_known_repositories#Pool()
Error detected while processing function vam#Scripts[22]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[30]..vam#install#Install[7]..vam#install#CompleteRepoData[10]..vam#install#LoadPool:
line    7:
E715: Dictionary required
E714: List required
Error detected while processing function vam#Scripts[22]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[30]..vam#install#Install[7]..vam#install#CompleteRepoData:
line   12:
E712: Argument of get() must be a List or Dictionary
Error detected while processing function vam#Scripts[22]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[30]..vam#install#Install[21]..vam#DisplayAddonInfoLines:
line   11:
E716: Key not present in Dictionary: url =~? '^\w\+://github\.com/'
E15: Invalid expression: repository.url =~? '^\w\+://github\.com/'
line   16:
E716: Key not present in Dictionary: url.' (type '.get(repository, 'type', 'archive').')',)
E116: Invalid arguments for function add
Plugin: tlib
name: 'tlib'
Target: /homeless-shelter/.vim/vim-addons/tlib
Dependency chain: tlib < vim-addon-completion < vim-addon-nix
Error detected while processing function vam#Scripts[22]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[30]..vam#install#Install[48]..vam#install#Checkout[8]..vam#vcs#Checkout:
line    1:
E716: Key not present in Dictionary: type)
E116: Invalid arguments for function has_key
E15: Invalid expression: has_key(s:c.scms, a:repository.type)
line   11:
E605: Exception not caught: Failure. Plugin directory /homeless-shelter/.vim/vim-addons/tlib should have been created but does not exist.
Error detected while processing function vam#Scripts[22]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[30]..vam#install#Install[48]..vam#install#Checkout:
line    8:
E171: Missing :endif
Error detected while processing function vam#Scripts[22]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[30]..vam#install#Install:
line   48:
E171: Missing :endif
Error detected while processing function vam#Scripts[22]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively:
line   30:
E171: Missing :endif
Error detected while processing function vam#Scripts[22]..vam#ActivateAddons[59]..vam#ActivateRecursively[36]..vam#ActivateDependencies[4]..vam#ActivateAddons[59]..vam#ActivateRecursively:
line   36:
E171: Missing :endif
Error detected while processing function vam#Scripts[22]..vam#ActivateAddons[59]..vam#ActivateRecursively:
line   36:
E171: Missing :endif
remote/host: generated rplugin manifest: /nix/store/ww6zah1qzf2fqilwjg7d2dyxq1jkr5c2-neovim-0.3.4/rplugin.vim
Generating rplugin.vim failed!
builder for '/nix/store/dfqwlmbhp1dlhkbkinl6ls66mv58dvak-neovim-0.3.4.drv' failed with exit code 1
```
It appears that something is incompatible/broken in the `vim-addon-nix` addon. It used to work until just recently.

### Steps to reproduce

The configuration file is described above. Import it into `configuration.nix` and try to build system that is dependent on neovim.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.10, NixOS, 19.03pre153894.a1935724197 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(root): `"nixos-19.03pre167359.ba9d958adfc"`
 - channels(nagisa): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54585
