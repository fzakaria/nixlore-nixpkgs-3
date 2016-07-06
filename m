From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dropbox broken due to hardcoded /usr/share/X11
Date: Wed, 06 Jul 2016 02:11:02 +0000
Message-ID: <16744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16744
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

dropbox runs but won't accept any keyboard input (which makes it impossible to log in). At startup, it also gives an error message about /usr/share/X11
### Steps to reproduce
```
$ /nix/store/0cdrakmdfgycm59kvwyljbfpmfvrrdyx-dropbox-4.4.29/bin/dropbox 
xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb
```
### Diagnosis

I've done some digging, and found a couple things. First, dropbox runs fine when /usr/share/X11 is bind mounted to the correct location in the nix store.
```
[anders@gurney:~]
$ unshare -m -r
[root@gurney:~]
$ mount --bind /nix/store/shi5k1kl27dz1ka1ngriqq1spqjza70l-xorg-server-1.18.3/ /usr/
[root@gurney:~]
$ /nix/store/0cdrakmdfgycm59kvwyljbfpmfvrrdyx-dropbox-4.4.29/bin/dropbox
```
also, the hardcoded string appears to be coming from `libQt5XcbQpa.so`, which possibly includes a bundled copy of libxkbcommon.
```
[anders@gurney:~]
$ strings /nix/store/0cdrakmdfgycm59kvwyljbfpmfvrrdyx-dropbox-4.4.29/opt/dropbox/libQt5XcbQpa.so.5 | grep /usr/share
/usr/share/X11/xkb
/usr/local/share/:/usr/share/
/usr/share/pixmaps
```
## Technical details
```
[anders@gurney:~]
$ nixos-version
16.09.git.c7000ef (Flounder)
[anders@gurney:~]
$ nix-env --version
nix-env (Nix) 1.11.2
[anders@gurney:~]
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09.git.c7000ef"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16744
