From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitor.nixos.org broken patch for rtv 1.4 -> 1.4.1 and CVE-2014-5979
Date: Sun, 12 Jul 2015 06:57:47 +0000
Message-ID: <8751.c120696393@nixpkgs.nixlore.dev>
In-Reply-To: <8751@nixpkgs.nixlore.dev>
References: <8751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8751#issuecomment-120696393
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis says the hash is wrong:

`output path ‘/nix/store/rnwlj9n5fiqcva2qqv5vbxifiqvd8a40-rtv-v1.4.1-src’ should have r:sha256 hash ‘0jh7gcj7fdclfjcyh6kzvz25p5ivw5jn5b1fy863223f7fm4j7fz’, instead has ‘1f0blrgaj0pggy8rmz49j8zl7gf1qz6jdwz36jgq0zj417i71bmx’`

Though to be honest, I have no idea where that hash came from. https://github.com/NixOS/nixpkgs/issues/6750 has an explanation of why the hash is not just the hash of v1.4.1.tar.gz from GitHub, but nix-prefetch-git claims the hash should be 8c868fe9b03d2d5cd47d9fe5490ca24427e74bc24d16492eca64c9bc9dd6f5b1. @copumpkin, since you were so helpful on the other thread, could you explain why my hash differs from what the Travis output said the hash should be?

```
$ pkgs/build-support/fetchgit/nix-prefetch-git --url https://github.com/michael-lazar/rtv --rev refs/tags/v1.4.1 --hash sha256
Initialized empty Git repository in /tmp/git-checkout-tmp-ni2yvNKz/git-export/.git/
remote: Counting objects: 25, done.
remote: Compressing objects: 100% (21/21), done.
remote: Total 25 (delta 0), reused 10 (delta 0), pack-reused 0
Unpacking objects: 100% (25/25), done.
From https://github.com/michael-lazar/rtv
 * tag               v1.4.1     -> FETCH_HEAD
Switched to a new branch 'fetchgit'
git revision is a34f91d4da264c5e06100074aed93d477ba88a32
git human-readable version is -- none --
fatal: unrecognized argument: --no-patch
Commit date is 
removing `.git'...
hash is 8c868fe9b03d2d5cd47d9fe5490ca24427e74bc24d16492eca64c9bc9dd6f5b1
path is /nix/store/hwkgiim35gnymi92xhssg6w9i9gijyny-git-export
8c868fe9b03d2d5cd47d9fe5490ca24427e74bc24d16492eca64c9bc9dd6f5b1
```
