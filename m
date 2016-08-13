From: "aklt" <aklt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rox-filer: init at 2.11
Date: Sat, 13 Aug 2016 13:39:08 +0000
Message-ID: <17650.c239621299@nixpkgs.nixlore.dev>
In-Reply-To: <17650@nixpkgs.nixlore.dev>
References: <17650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17650#issuecomment-239621299
X-GitHub-Login: aklt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied fixes from your comments and squashed, but:

For some reason the prefetch gives me a different hash than when I run
fetchFromGithub.  I ran into this problem with fetchFromGit too, that's why
I originally downloaded the tarball instead.

```
# nix-prefetch-git --url https://github.com/rox-desktop/rox-filer --rev 2b9737f13900d68a2726cab6812f950157345345
Initialized empty Git repository in /tmp/git-checkout-tmp-GvEmYZa9/rox-filer-2b9737f/.git/
remote: Counting objects: 285, done.
remote: Compressing objects: 100% (271/271), done.
remote: Total 285 (delta 21), reused 189 (delta 8), pack-reused 0
Receiving objects: 100% (285/285), 1.50 MiB | 538.00 KiB/s, done.
Resolving deltas: 100% (21/21), done.
From https://github.com/rox-desktop/rox-filer
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...

git revision is 2b9737f13900d68a2726cab6812f950157345345
path is /nix/store/x3h8zmzr5yz2kl2n6mcdvmml2sl9fzm3-rox-filer-2b9737f
git human-readable version is -- none --
Commit date is 2014-11-29 12:28:51 +0000
hash is 149m1fqq910krjs8pms8qpmmkxxw9lfz4svn1sixr59yisyq5sbg
{
  url = "https://github.com/rox-desktop/rox-filer";
  rev = "2b9737f13900d68a2726cab6812f950157345345";
  sha256 = "149m1fqq910krjs8pms8qpmmkxxw9lfz4svn1sixr59yisyq5sbg";
}
```

But when I run `nix-build -A rox-filer` I get a different sha:

```
# nix-build -A rox-filer
these derivations will be built: /nix/store/76kx6jk2ldpm5yy4cq3vz5smnyq8kiss-rox-filer-2b9737f13900d68a2726cab6812f950157345345-src.drv
  /nix/store/pz43vgl45x1dkfmw6rnqb84hpnyw2sw0-rox-filer-2.11.drv
building path(s) ‘/nix/store/ixwwp5d4fylgpn6xsymi8cfzshyln33j-rox-filer-2b9737f13900d68a2726cab6812f950157345345-src’

trying https://github.com/rox-desktop/rox-filer/archive/2b9737f13900d68a2726cab6812f950157345345.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                             Dload  Upload   Total   Spent    Left  Speed
100   163    0   163    0     0    233      0 --:--:-- --:--:-- --:--:--   233
100 1654k  100 1654k    0     0   688k      0  0:00:02  0:00:02 --:--:-- 1183k
unpacking source archive /tmp/nix-build-rox-filer-2b9737f13900d68a2726cab6812f950157345345-src.drv-0/2b9737f13900d68a2726cab6812f950157345345.tar.gz
output path ‘/nix/store/ixwwp5d4fylgpn6xsymi8cfzshyln33j-rox-filer-2b9737f13900d68a2726cab6812f950157345345-src’ has r:sha256 hash ‘0vl4c05fscpkmp7jbxy7r17jgw9rwcl6alcvljfqcc6qkpq2p6ld’ when ‘1wvhrb61z0anjvmfph693dx34m0qfjnv82zm5dhal9sb7p7sg7a2’ was expected
cannot build derivation ‘/nix/store/pz43vgl45x1dkfmw6rnqb84hpnyw2sw0-rox-filer-2.11.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/pz43vgl45x1dkfmw6rnqb84hpnyw2sw0-rox-filer-2.11.drv’ failed
```

Trying with different switches to `nix-prefetch-git` chaged the hash value, but not to the right value,
so I boldly copied the hash value that `nix-build` tells me is expected,... thereby possibly compromising my maching, heh.

What is the right way to prefetch the hash value?
