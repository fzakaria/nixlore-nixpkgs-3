From: "xunam" <xunam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim_configurable packpath order
Date: Tue, 14 Apr 2020 20:44:04 +0000
Message-ID: <85250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85250
X-GitHub-Login: xunam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `vim_configurable` with custom packages (using Vim 8 native packages), the `packpath` setting lists the generated package folder *after* standard vim files. As a consequence, for instance, filetype plugins defined in packages cannot override default filetype plugins.

I spotted this issue when switching from a configuration with packages in `~/.vim/pack` to a new configuration with a custom vim built by nix using my set of packages. I use `vimtex` for LaTeX and it suddenly stopped loading automatically, reverting to the standard `tex` plugin, but still saying `:call vimtex#init()` did activate it.

The point of using packages is to extend the behaviour of default Vim, so it is only natural to load packages before default files.

**To Reproduce**
Steps to reproduce the behavior (I take the `vimtex` package as an example for illustration):
1. Define a customized vim package with the `vimtex` plugin, e.g. put this in your `config.nix` file:

    ```
    with import <nixpkgs> {}; {
      packageOverrides = pkgs: with pkgs; {
        myVim = vim_configurable.customize {
          name = "vim";
          vimrcConfig.packages.foo.start = [ pkgs.vimPlugins.vimtex ];
        };
      };
    }
    ```
2. Install it, e.g. `nix-env -iA nixos.myVim`
3. Edit a latex file: `vim a.tex`
4. Call a command specific command: `:VimtexInfo`

Then the command does not exist, which shows that the ftplugin was not activated.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.30, NixOS, 20.03beta1155.29eddfc36d7 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta1155.29eddfc36d7"`
 - channels(manu): `"nixos-19.09-19.09.2405.f6c1d3b113c, nixos-20.03-20.03beta1301.708cb6b307b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85250
