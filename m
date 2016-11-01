From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-git fails for some SSH URLs
Date: Tue, 01 Nov 2016 19:22:27 +0000
Message-ID: <20064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20064
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

### Steps to reproduce
```
cd ~
mkdir testgit
cd testgit
git init .
touch blah
git commit -am "blah"

nix-prefetch-git youruser@yourhost:~/testgit # works
nix-prefetch-git youruser@yourhost:testgit # fails
```
Log:
```
ryantm@ryantm-dev-1604 ~ (master)$ nix-prefetch-git ryantm@ryantm-dev-1604:~/testgit
Initialized empty Git repository in /tmp/git-checkout-tmp-m5o3csiI/testgit/.git/
remote: Counting objects: 3, done.        
remote: Total 3 (delta 0), reused 0 (delta 0)        
Unpacking objects: 100% (3/3), done.
From ryantm-dev-1604:~/testgit
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...

git revision is b9c33fe461571d5006a23e33187e8faceaa59e26
path is /nix/store/k9kv6bx12fp3nkdldv70yf07b5ajj1nk-testgit
git human-readable version is -- none --
Commit date is 2016-11-01 12:03:26 -0700
hash is 1s84cxksj044yzygidpslzxcw7jx5zhnyv8bgd0dx9c5vclf0ywk
{
  "url": "ryantm@ryantm-dev-1604:~/testgit",
  "rev": "b9c33fe461571d5006a23e33187e8faceaa59e26",
  "date": "2016-11-01T12:03:26-07:00",
  "sha256": "1s84cxksj044yzygidpslzxcw7jx5zhnyv8bgd0dx9c5vclf0ywk"
}

ryantm@ryantm-dev-1604 ~ (master)$ nix-prefetch-git ryantm@ryantm-dev-1604:testgit
Initialized empty Git repository in /tmp/git-checkout-tmp-f8C9HoRX/ryantm@ryantm-dev-1604:testgit/.git/
remote: Counting objects: 3, done.        
remote: Total 3 (delta 0), reused 0 (delta 0)        
Unpacking objects: 100% (3/3), done.
From ryantm-dev-1604:testgit
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
error: invalid character ‘@’ in name ‘ryantm@ryantm-dev-1604:testgit’
```
It looks like the problem is in how it generates the temporary directory. In the failing case it contains the full url in the working case it just contains the part after ~/

## Technical details
```
lsb_release -a
No LSB modules are available.
Distributor ID:	Ubuntu
Description:	Ubuntu 16.04.1 LTS
Release:	16.04
Codename:	xenial

 nix-env --version
nix-env (Nix) 1.11.4

nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03pre94812.3c6e0f1"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20064
