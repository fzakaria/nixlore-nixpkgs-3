From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some user-set aliases get ignored
Date: Sun, 02 Apr 2017 10:36:36 +0000
Message-ID: <24560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24560
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The shell aliases that get set inside [nixos/modules/programs/shell.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/shell.nix#L17-L21')  will overide the user-set shellAliases.

I think that this module should use `lib.mkDefault` for each seperate alias. But I did not get that working.
### Steps to reproduce
#### configuration.nix
```nix
{ ... }:
{
  environment.shellAliases = {
    l = "ls -laXF --group-directories-first";
  };
}
```
#### bash
```shell
> alias
l='ls -alh'
ll='ls -l'
ls='ls --color=tty'
run-help=man
which-command=whence
```
## Technical details
* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`17.09.git.03a969d (Hummingbird)`
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24560
