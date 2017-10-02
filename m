From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-crypt brakes when updated and garbage collected
Date: Mon, 02 Oct 2017 20:36:40 +0000
Message-ID: <30034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30034
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When a git repository has been initialized by a previous version of `git-crypt` and that version is then garbage collected, any action in that repo which call `git-crypt` will fail and leave it in a dirty state.

For example:
``` shell
$ git pull              
remote: Counting objects: 15, done.
remote: Compressing objects: 100% (7/7), done.
remote: Total 15 (delta 8), reused 15 (delta 8), pack-reused 0
Dépaquetage des objets: 100% (15/15), fait.
Depuis github.com:bricewge/dotfiles
   a048cac..0ac50d0  master     -> origin/master
Mise à jour a048cac..0ac50d0
"/nix/store/rm8qrab0zzvzchbfhnaiwnsmfx81978j-git-crypt-0.5.0/bin/.git-crypt-wrapped" smudge: /nix/store/rm8qrab0zzvzchbfhnaiwnsmfx81978j-git-crypt-0.5.0/bin/.git-crypt-wrapped: No such file or directory
error: external filter '"/nix/store/rm8qrab0zzvzchbfhnaiwnsmfx81978j-git-crypt-0.5.0/bin/.git-crypt-wrapped" smudge' failed 127
error: external filter '"/nix/store/rm8qrab0zzvzchbfhnaiwnsmfx81978j-git-crypt-0.5.0/bin/.git-crypt-wrapped" smudge' failed
fatal: ssh/config: smudge filter git-crypt failed
$ cat .git/config                                                              
...
[filter "git-crypt"]
	smudge = \"/nix/store/rm8qrab0zzvzchbfhnaiwnsmfx81978j-git-crypt-0.5.0/bin/.git-crypt-wrapped\" smudge
	clean = \"/nix/store/rm8qrab0zzvzchbfhnaiwnsmfx81978j-git-crypt-0.5.0/bin/.git-crypt-wrapped\" clean
	required = true
[diff "git-crypt"]
	textconv = \"/nix/store/rm8qrab0zzvzchbfhnaiwnsmfx81978j-git-crypt-0.5.0/bin/.git-crypt-wrapped\" diff
$ LC_ALL=C ls -alh /nix/store/rm8qrab0zzvzchbfhnaiwnsmfx81978j-git-crypt-0.5.0/
ls: cannot access '/nix/store/rm8qrab0zzvzchbfhnaiwnsmfx81978j-git-crypt-0.5.0/': No such file or directory
$ ls -alh `which git-crypt`                                           
lrwxrwxrwx 1 root root 73  1 janv.  1970 /run/current-system/sw/bin/git-crypt -> /nix/store/crfcafccmxa2kj6mrvlnfmivbzmp1qnm-git-crypt-0.5.0/bin/git-crypt
```

To fix it I would patch `git-crypt` so that `git crypt init` wouldn't set absolutes paths in `.git/config` but use `git-crypt` instead. It is related to this [commit](https://github.com/AGWA/git-crypt/commit/b47176e6a8b202380cb11fa3d0b2fd7331ead029) from `git-crypt`.

### Steps to reproduce
1. `git crypt unlock`
2. `nixos-rebuild --switch`
3. `nix-collect-garbage -d`
4. `git pull`

## Technical details

* System: 17.09beta1314.dc4750b3c3 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "17.09beta1314.dc4750b3c3"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30034
