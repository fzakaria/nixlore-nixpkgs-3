From: "urbainvaes" <urbainvaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Many seemingly uncorrelated issues
Date: Sat, 19 May 2018 14:14:09 +0000
Message-ID: <40773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40773
X-GitHub-Login: urbainvaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Many things are broken. I suppose that there is a common cause to  all the breakage, but I haven't been able to find it, so any help would be greatly appreciated.

- When I run `git pull <my-nixos-server> master`, I get the following errors:
```
/etc/zshenv:10: command not found: mkdir
/etc/zshenv:11: command not found: stat
/etc/zshenv:11: command not found: id
/etc/zshenv:32: command not found: mkdir
/etc/zshenv:33: command not found: stat
/etc/zshenv:33: command not found: id
WARNING: Can't exec "git": No such file or directory at /nix/store/1sf70s8900lfp1f7pifbiaai1blaiskz-gitolite-3.6.7/bin/lib/Gitolite/Common.pm line 150.

fatal: Could not read from remote repository.

Please make sure you have the correct access rights

```
- When I try `sudo su` on the server, I get these warnings:
```
[server] ~/dotfiles $ sudo su                                                                                                                          ~/dotfiles
Alias tip: _ su
mkdir: missing operand
Try 'mkdir --help' for more information.
stat: missing operand
Try 'stat --help' for more information.
WARNING: bad ownership on

```
- When I try to update using `sudo nixos-rebuild switch`, I get the following warnings:
```
[server] ~/nix $ sudo nixos-rebuild switch                                                                                                       
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring                                                                 
building Nix...                                                                                                                                       
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring                                                                 
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring                                                                 
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring                                                                 
building the system configuration...                                                                                                                  
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring                                                                 
updating GRUB 2 menu...                                                                                                                               
activating the configuration...                                                                                                                       
warning: not applying UID change of user ‘prosody’ (1003 -> 149)                                                                                      
setting up /etc...                                                                                                                                    
setting up tmpfiles   
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
these paths will be fetched (0.56 MiB download, 2.75 MiB unpacked):
  /nix/store/9yhr50rvn6sw3i1sky125p0fgyb2fr1r-bash-4.4-p19-man
  /nix/store/fcvnn0gkdlg60z49rbp60dchvnrlg4fr-bash-4.4-p19-dev
  /nix/store/fjazq1b9xkgjamx9g9wxsv0mcix1k2gw-bash-4.4-p19-dev
  /nix/store/l9jc3w9q4wc6yn85yz8bdmjl1d52s05i-bash-4.4-p19-doc
  /nix/store/lv10424kaqa9gxajpmq3qd8iydwqi6cw-bash-4.4-p19-info
copying path '/nix/store/l9jc3w9q4wc6yn85yz8bdmjl1d52s05i-bash-4.4-p19-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/lv10424kaqa9gxajpmq3qd8iydwqi6cw-bash-4.4-p19-info' from 'https://cache.nixos.org'...
copying path '/nix/store/fjazq1b9xkgjamx9g9wxsv0mcix1k2gw-bash-4.4-p19-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fcvnn0gkdlg60z49rbp60dchvnrlg4fr-bash-4.4-p19-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9yhr50rvn6sw3i1sky125p0fgyb2fr1r-bash-4.4-p19-man' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.77, NixOS, 18.09pre140440.e86be6919ad (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(urbain): `"nixos-18.03pre118631.66b63d2f5a"`
 - channels(root): `"nixos, unstable-18.03pre114421.799435b7ca"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40773
