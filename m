From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub output changed -- cannot build lua-mode
Date: Thu, 31 Jan 2019 11:37:53 +0000
Message-ID: <54641.c459313343@nixpkgs.nixlore.dev>
In-Reply-To: <54641@nixpkgs.nixlore.dev>
References: <54641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54641#issuecomment-459313343
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to debug this I checked this, which I guess is one of the steps which I guess is what @Infinisil was doing:
```
$ nix-prefetch-git --no-deepClone git://github.com/immerrr/lua-mode.git 95c64bb5634035630e8c59d10d4a1d1003265743
Initialized empty Git repository in /tmp/git-checkout-tmp-ONpIaN9L/lua-mode-95c64bb/.git/
remote: Enumerating objects: 24, done.
remote: Counting objects: 100% (24/24), done.
remote: Compressing objects: 100% (21/21), done.
remote: Total 24 (delta 0), reused 10 (delta 0), pack-reused 0
Unpacking objects: 100% (24/24), done.
From git://github.com/immerrr/lua-mode
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...

git revision is 95c64bb5634035630e8c59d10d4a1d1003265743
path is /nix/store/k8q2802zz5y6x4zk6nkxcdfybgpj7qs5-lua-mode-95c64bb
git human-readable version is -- none --
Commit date is 2019-01-13 13:50:39 +0300
hash is 1mra4db25ds64526dsj8m5yv0kfq3lgggjh1x6xmqypdaryddbcp
{
  "url": "git://github.com/immerrr/lua-mode.git",
  "rev": "95c64bb5634035630e8c59d10d4a1d1003265743",
  "date": "2019-01-13T13:50:39+03:00",
  "sha256": "1mra4db25ds64526dsj8m5yv0kfq3lgggjh1x6xmqypdaryddbcp",
  "fetchSubmodules": false
}
```

When I searched for the new hash on github I found @jwiegley had added the new hash as an override:
https://github.com/jwiegley/nix-config/commit/103bcb6f9233ad28f55c297f87ec53d82e704987#diff-1fbf255f21bddf22c0f9c81fbe448bcfR823

So I am doing the same for now. In case anyone wants a temporary workaround.
