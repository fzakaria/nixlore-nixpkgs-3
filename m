From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam not starting [steam not found] (18.03)
Date: Sat, 16 Jun 2018 21:29:51 +0000
Message-ID: <42114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42114
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to start steam, steam does not start with the following message:

```
cp: cannot create regular file '/home/user/Desktop/steam.desktop': Permission denied
Running Steam on nixos 18.03.132645.43c77db3aa5 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
/home/user/.local/share/Steam/steam.sh: line 755: /home/user/.local/share/Steam/ubuntu12_32/steam: No such file or directory
```

### Steps to reproduce
```
$ rm -rf .steam .local/share/Steam
$ nix-env -e steam
$ sudo nix-channel --update
$ nix-env -iA nixos.steam
$ steam
Setting up Steam content in /home/user/.local/share/Steam
cp: cannot create regular file '/home/user/Desktop/steam.desktop': Permission denied
Running Steam on nixos 18.03.132645.43c77db3aa5 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
/home/user/.local/share/Steam/steam.sh: line 755: /home/user/.local/share/Steam/ubuntu12_32/steam: No such file or directory
```

```
$ ls -al /home/user/.local/share/Steam/ubuntu12_32/steam
-rwx------ 1 user users 4554470 Nov 17  2015 /home/user/.local/share/Steam/ubuntu12_32/steam
$  pwd
/home/user/.local/share/Steam
$  ls -a
.  ..  bootstrap.tar.xz  linux32  steamdeps.txt  steam_install_agreement.txt  steam.sh  ubuntu12_32
```

## Technical details

 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.136, NixOS, 18.03.132645.43c77db3aa5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(user): `""`
 - channels(root): `"nixos-18.03.132684.f3c913d466f, nixos-unstable-18.09pre142796.4b649a99d84"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42114
