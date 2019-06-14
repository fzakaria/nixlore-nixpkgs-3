From: "zetok" <zetok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix crashes/fails on cache update/searching with newest release of nixpkgs
Date: Fri, 14 Jun 2019 20:43:42 +0000
Message-ID: <63138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63138
X-GitHub-Login: zetok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Not sure what the actual issue is. Running the same command can result in different outcomes, depending on (I guess) how stars align. It started happening after I've ran `nix-channel --update`.

Output from some runs:

```
$ nix search -u libreoffice
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
Aborted (core dumped)
$ nix-env -qaP libreoffice
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
Segmentation fault (core dumped)
$ nix-env -qaP libreoffice
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error: infinite recursion encountered, at /nix/store/b3nbg096np1s7wdkzxnd56z4jq9bvg3i-nixpkgs-19.09pre182571.e829aeefa35/nixpkgs/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix:21:63
```

Third time's the charm!

With that I've searched around and found https://github.com/NixOS/nix/issues/2147 . Using workaround from the linked in the issue bugzilla entry ( https://gcc.gnu.org/bugzilla/show_bug.cgi?id=83754#c1 ):

```
$ ulimit -s 819200
$ nix-env -qaP libreoffice
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error: attribute 'isFunction' missing, at /nix/store/0bkw60rp78dslmvd0yf596n8bms2s326-nixpkgs/nixpkgs/lib/customisation.nix:70:47
$ nix-env -qaP libreoffice
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
Segmentation fault (core dumped)
$ nix-env -qaP libreoffice
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
Segmentation fault (core dumped)
$ nix-env -qaP libreoffice
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
Segmentation fault (core dumped)
$ nix-env -qaP libreoffice
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error: infinite recursion encountered, at /nix/store/ipgl2f85s51gx0xfb3l03ri0krijpyxx-nixpkgs-19.09pre182717.b58ada326aa/nixpkgs/pkgs/applications/editors/emacs-modes/melpa-packages.nix:21:56
$ nix search -u libreoffice
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
$ echo $?
0
```


### Steps to reproduce



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.7-gentoo, Gentoo, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(zetok): `"nixpkgs-19.09pre182717.b58ada326aa"`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - nixpkgs: `/home/zetok/.nix-defexpr/channels/nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63138
