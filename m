From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-review is incompatible with git 2.15+ in 18.03
Date: Mon, 16 Apr 2018 19:04:47 +0000
Message-ID: <39012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39012
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

git-review fails to set upstream branch when a patch is fetched with -d. This issue was fixed in git-review 1.26.0 that is part of master but was not backported to 18.03.

### Steps to reproduce

```
$ git clone https://github.com/openstack/neutron
$ cd neutron
$ git review -d 556667
The authenticity of host '[review.openstack.org]:29418 ([104.130.246.91]:29418)' can't be established.
RSA key fingerprint is SHA256:RXNl/GKyDaKiIQ93BoDvrNSKUPFvA1PNeAO9QiirYZU.
Are you sure you want to continue connecting (yes/no)? yes
Could not connect to gerrit.
Enter your gerrit username: ihrachys
Trying again with ssh://ihrachys@review.openstack.org:29418/openstack/neutron.git
Creating a git remote called "gerrit" that maps to:
	ssh://ihrachys@review.openstack.org:29418/openstack/neutron.git

This repository is now set up for use with git-review. You can set the
default username for future repositories with:
  git config --global --add gitreview.username "ihrachys"

Downloading refs/changes/67/556667/18 from gerrit
Cannot set upstream to remote branch
The following command failed with exit code 128
    "git branch --set-upstream review/ihar_hrachyshka/bp/adopt-oslo-versioned-objects-for-db gerrit/master"
-----------------------
fatal: the '--set-upstream' option is no longer supported. Please use '--track' or '--set-upstream-to' instead.
-----------------------
```

## Technical details

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.34, NixOS, 18.03.132013.41b1c57d8dd (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03.132013.41b1c57d8dd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39012
