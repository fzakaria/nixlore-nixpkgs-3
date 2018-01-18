From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Jupyterhub
Date: Thu, 18 Jan 2018 20:09:56 +0000
Message-ID: <31871.c358766907@nixpkgs.nixlore.dev>
In-Reply-To: <31871@nixpkgs.nixlore.dev>
References: <31871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31871#issuecomment-358766907
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ixxie if I can give you a little hand.
``` bash
git rebase --interactive 6f5cf6b^
```
Will start an intarctive rebase just before your first commit.
Select the following:
``` bash
pick 6f5cf6b90af Added myself (ixxie) as maintainer.
s 6d3515bc869 Initial commit of the Jupyterhub package (not building).
s a10221a7e82 First draft of pythonPackages.python-oauth2
s ae159093a6b Got python-oauth2 to build by setting doCheck = false.
s da7f0a10832 Got jupyterhub to build by tweaking depenendencies and phases.
s 77f31d6b1ea Style cleanup for jupyterhub python module.
s 2301b3871eb jupyterhub: init at 0.8.1
pick 94ef6d2c661 pythonPackages.pamela: fix resolution of libpam.so
d 8497568a75d jupyterhub: various tweaks/fixes
d 66a5b853cad Rebuilt Node packages.
d cd1e91a876f Rebuilt node packages again.

# Rebase 9be54c61a2c..cd1e91a876f onto 9be54c61a2c (11 commands)
#
# Commands:
# p, pick = use commit
# r, reword = use commit, but edit the commit message
# e, edit = use commit, but stop for amending
# s, squash = use commit, but meld into previous commit
# f, fixup = like "squash", but discard this commit's log message
# x, exec = run command (the rest of the line) using shell
# d, drop = remove commit
#
```
We are squashing all of the commits about jupyterhub together
and keeping the commit for pythonPackages.pamela: fix resolution of libpam.so

**notes:**
 * author information will be merged
 * we are dropping last 3 commits we will cherry-pick it later

This should go smoothly, and you should see this:

```
# This is a combination of 7 commits.
# This is the 1st commit message:

Added myself (ixxie) as maintainer.

# This is the commit message #2:

Initial commit of the Jupyterhub package (not building).

# This is the commit message #3:

First draft of pythonPackages.python-oauth2

# This is the commit message #4:

Got python-oauth2 to build by setting doCheck = false.

# This is the commit message #5:

Got jupyterhub to build by tweaking depenendencies and phases.

# This is the commit message #6:

Style cleanup for jupyterhub python module.

# This is the commit message #7:

jupyterhub: init at 0.8.1
```

Delete everything but the last line (This will be your final commit message).
And it should then apply the pamela fix.

Once it is done, we will cherry-pick @cstrahan's commit.
``` bash
git-cherry pick df4b90b 
```
Of course you get conflicts. (Don't worry)
`pkgs/development/node-packages/node-packages-v6.nix` is a generated file (You should not edit it by hand !!!)
So let's generate it (it will take a while):
``` bash
cd pkgs/development/node-packages/
./generate.sh 
```
Once this is over, add it and continue the cherry-pick:
``` bash
git add node-packages-v6.nix
git cherry-pick --continue
```

and voilà !
It should look like there [aborsu/nixpkgs#ixxie-jupyterhub](https://github.com/aborsu/nixpkgs/tree/ixxie-jupyterhub)
