From: "sboosali" <sboosali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dwarf-fortress won't start
Date: Mon, 20 Mar 2017 01:36:09 +0000
Message-ID: <24104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24104
X-GitHub-Login: sboosali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

dwarf-fortress won't start.

### Steps to reproduce
```
$ nix-env -i dwarf-fortress-0.43.05
Packages to install: 1
replacing old ‘dwarf-fortress-0.43.05’
installing ‘dwarf-fortress-0.43.05’
these derivations will be built:
  /nix/store/8a611gzsn1njk91rzlf22mw9jmrqhcxa-dwarf-fortress-env-0.43.05.drv
  /nix/store/8ba4fn7sm0jlrx8j160n3232pb90bwsv-dwarf-fortress-init.drv
  /nix/store/dvmawrr2j3ai2h4wi5g3a595kswqf97s-dwarf-fortress-0.43.05.drv
building path(s) ‘/nix/store/62ghk1nkrykch7cbww7084cs70xa5ss8-dwarf-fortress-env-0.43.05’
created 13 symlinks in user environment
building path(s) ‘/nix/store/9sk2spw1ff262swri24cl8xh9z9fccwd-dwarf-fortress-init’
building path(s) ‘/nix/store/ppsr6gf4nkyvnb2ffkb8iagvaki36yh7-dwarf-fortress-0.43.05’
building path(s) ‘/nix/store/09panivjzb8k0jdnh99jbqlkcxwkzpj2-user-environment’
created 3883 symlinks in user environment

$ dwarf-fortress 
Using /home/sboo/.local/share/df_linux as Dwarf Fortress overlay directory.
If you do any changes in it, don't forget to clean it when updating the game version!
We try to detect changes based on data directories being symbolic links -- keep this in mind.

/nix/store/9sk2spw1ff262swri24cl8xh9z9fccwd-dwarf-fortress-init: line 9: ./result/bin/mkdir: No such file or directory
```
i tried deleting the directory (the suggestion), still didn't work.

## Technical details
```
$ nixos-version
16.09.1272.81428dd (Flounder)

$ nix-env --version
nix-env (Nix) 1.11.4

$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09.1272.81428dd"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24104
