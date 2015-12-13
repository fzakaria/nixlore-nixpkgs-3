From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: output improvements
Date: Sun, 13 Dec 2015 10:31:04 +0000
Message-ID: <11671.c164246041@nixpkgs.nixlore.dev>
In-Reply-To: <11671@nixpkgs.nixlore.dev>
References: <11671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11671#issuecomment-164246041
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, I shoud have clarified - I kept pretty much the same stderr output, if you don't use `--quiet`:

```
/home/tim/dev/nix/nixpkgs/pkgs/build-support/fetchgit/nix-prefetch-git (pwd)
Initialized empty shared Git repository in /tmp/git-checkout-tmp-Scpm4PZP/git-export/.git/
remote: Counting objects: 15505, done.
remote: Compressing objects: 100% (11031/11031), done.
remote: Total 15505 (delta 662), reused 11697 (delta 429)
Receiving objects: 100% (15505/15505), 10.93 MiB | 6.23 MiB/s, done.
Resolving deltas: 100% (662/662), done.
From /home/tim/dev/nix/nixpkgs
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...

git revision is d27f16399d9e5459bf7a829b7f18e8a7eee314be
path is /nix/store/3adww6zk3pzqhb748cx8vxgl6ijqk5pj-git-export
git human-readable version is -- none --
Commit date is 2015-12-13 17:22:59 +1100
hash is 453b04608f0ca057e26f9c45cfa65630f09bfb3d5492ae338801bd4b14befd68
{
  url = "/home/tim/dev/nix/nixpkgs";
  rev = "d27f16399d9e5459bf7a829b7f18e8a7eee314be";
  sha256 = "453b04608f0ca057e26f9c45cfa65630f09bfb3d5492ae338801bd4b14befd68";
}
```

I thought about `--expr` which is equivalent to your `--output=nix` option, and that would definitely be an improvement. But unless anyone actually actively prefers the current output, I'd like to make this the default so that it's better for everyone, not just those who know about or think to look for the flag.
