From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] #ewemoa assisted me to add the libcouchbase library
Date: Tue, 23 Sep 2014 05:06:53 +0000
Message-ID: <4140.c56476755@nixpkgs.nixlore.dev>
In-Reply-To: <4140@nixpkgs.nixlore.dev>
References: <4140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4140#issuecomment-56476755
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not what the error means. It simply means that the sha256 you said the git checkout had is not the same as what the builder downloaded.

Unfortunately I have no idea how to get the hash that Travis got, I get yet another hash:

```
[shana@lenalee:/tmp]$ ~/programming/nixpkgs/pkgs/build-support/fetchgit/nix-prefetch-git --url https://github.com/couchbase/libcouchbase.git --rev bd3a20f9e18a69dca199134956fd4ad3e1b80ca8 --leave-dotGit
Initialized empty Git repository in /tmp/git-checkout-tmp-YOBmSHEc/git-export/.git/
fatal: Invalid refspec '+refs/tags/2.4.1^{}'
remote: Counting objects: 15006, done.
remote: Compressing objects: 100% (5650/5650), done.
remote: Total 15006 (delta 9026), reused 14922 (delta 8968)
Receiving objects: 100% (15006/15006), 8.87 MiB | 2.79 MiB/s, done.
Resolving deltas: 100% (9026/9026), done.
From https://github.com/couchbase/libcouchbase
 * [new branch]      master     -> origin/master
 * [new branch]      packet-ng  -> origin/packet-ng
 * [new branch]      release10  -> origin/release10
 * [new branch]      release23  -> origin/release23
 * [new tag]         0.2        -> 0.2
 * [new tag]         0.2.0      -> 0.2.0
 * [new tag]         0.3.0      -> 0.3.0
 * [new tag]         1.0.0      -> 1.0.0
 * [new tag]         1.0.1      -> 1.0.1
 * [new tag]         1.0.2      -> 1.0.2
 * [new tag]         1.0.3      -> 1.0.3
 * [new tag]         1.0.4      -> 1.0.4
 * [new tag]         1.0.5      -> 1.0.5
 * [new tag]         1.0.6      -> 1.0.6
 * [new tag]         1.0.7      -> 1.0.7
 * [new tag]         1.1.0dp    -> 1.1.0dp
 * [new tag]         1.1.0dp2   -> 1.1.0dp2
 * [new tag]         1.1.0dp3   -> 1.1.0dp3
 * [new tag]         1.1.0dp4   -> 1.1.0dp4
 * [new tag]         1.1.0dp5   -> 1.1.0dp5
 * [new tag]         1.1.0dp6   -> 1.1.0dp6
 * [new tag]         1.1.0dp7   -> 1.1.0dp7
 * [new tag]         1.1.0dp8   -> 1.1.0dp8
 * [new tag]         1.1.0dp9   -> 1.1.0dp9
 * [new tag]         2.0.0      -> 2.0.0
 * [new tag]         2.0.0beta  -> 2.0.0beta
 * [new tag]         2.0.0beta2 -> 2.0.0beta2
 * [new tag]         2.0.0beta3 -> 2.0.0beta3
 * [new tag]         2.0.1      -> 2.0.1
 * [new tag]         2.0.2      -> 2.0.2
 * [new tag]         2.0.3      -> 2.0.3
 * [new tag]         2.0.4      -> 2.0.4
 * [new tag]         2.0.5      -> 2.0.5
 * [new tag]         2.0.6      -> 2.0.6
 * [new tag]         2.0.7      -> 2.0.7
 * [new tag]         2.1.0      -> 2.1.0
 * [new tag]         2.1.1      -> 2.1.1
 * [new tag]         2.1.2      -> 2.1.2
 * [new tag]         2.1.3      -> 2.1.3
 * [new tag]         2.2.0      -> 2.2.0
 * [new tag]         2.3.0      -> 2.3.0
 * [new tag]         2.3.0-dp2  -> 2.3.0-dp2
 * [new tag]         2.3.1      -> 2.3.1
 * [new tag]         2.3.2      -> 2.3.2
 * [new tag]         2.4.0      -> 2.4.0
 * [new tag]         2.4.0-beta -> 2.4.0-beta
 * [new tag]         2.4.0-dp1  -> 2.4.0-dp1
 * [new tag]         2.4.1      -> 2.4.1
Switched to a new branch 'fetchgit'
git revision is bd3a20f9e18a69dca199134956fd4ad3e1b80ca8
git human-readable version is 2.4.1
hash is 27f1b086b1a052fa755c1bb3c7efa242681a36d06557d8cd3266db3fc21b19b9
path is /nix/store/scb4533mlbzapv2j68n6a3w87bg28mjy-git-export
27f1b086b1a052fa755c1bb3c7efa242681a36d06557d8cd3266db3fc21b19b9
```

I wonder what's happening here…
