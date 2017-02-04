From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Meta refactor
Date: Sat, 04 Feb 2017 19:07:49 +0000
Message-ID: <22277.c277467500@nixpkgs.nixlore.dev>
In-Reply-To: <22277@nixpkgs.nixlore.dev>
References: <22277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22277#issuecomment-277467500
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose I'll have to look at the performance again.  For `nix-env -qa` it seemed OK but eval-release shows a significant performance hit:
```
$ time nix-instantiate --eval --strict --show-trace ./maintainers/scripts/eval-release.nix > /dev/null
36.16user 0.71system 0:24.42elapsed 150%CPU (0avgtext+0avgdata 2578940maxresident)k
```
```
$ time nix-instantiate --eval --strict --show-trace ./maintainers/scripts/eval-release.nix > /dev/null
46.40user 0.89system 0:32.41elapsed 145%CPU (0avgtext+0avgdata 3273876maxresident)k
```
(taken from the `tarball` job; similar to Hydra's evaluation)
