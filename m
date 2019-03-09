From: "lrworth" <lrworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim-stylish-haskell must depend on haskellPackages.stylish-haskell
Date: Sat, 09 Mar 2019 00:30:11 +0000
Message-ID: <57099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57099
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

vim-stylish-haskell plugin (nixpkgs.vimPlugins.vim-stylish-haskell) has a runtime dependency on stylish-haskell (nixpkgs.haskellPackages.stylish-haskell) which is not declared.

### Steps to reproduce

1. Place this in ~/.config/nixpkgs/config.nix:
```
{
   packageOverrides = pkgs: with pkgs; {
      neovim = neovim.override {
        configure = {
          packages.myVimPackage = with pkgs.vimPlugins; {
            start = [ vim-stylish-haskell ];
          };
        };
      };
   };
}
```
2. `nix-env -i neovim`
3. Open a Haskell file, e.g. `nvim test.hs`.
4. Save it `:w!`

Observe error message about bash being run with no arguments. This does not happen if you have previously run `nix-env -iA nixpkgs.haskellPackages.stylish-haskell`.

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.3`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(lukeworth): `"nixpkgs-19.09pre171945.b36dc66bfea"`
 - nixpkgs: `/Users/lukeworth/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57099
