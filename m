From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various python
Date: Fri, 17 Feb 2017 09:23:11 +0000
Message-ID: <22873.c280599343@nixpkgs.nixlore.dev>
In-Reply-To: <22873@nixpkgs.nixlore.dev>
References: <22873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22873#issuecomment-280599343
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get some bizarre errors for rpy2 when building on debian [1] but on nixos `nox-review pr 22873`  now succeeds after fixing unrelated failures in vega and altair.

Can't wait for PR testing by Hydra!

[1] - linking again the local readline .. bizarre, but rpy2 does a lot of weird stuff anyway due to R being weird.
```
ldd /nix/store/dsg3kdf3z1gc4ycdk74b11s51svywix9-python2.7-rpy2-2.8.2/lib/python2.7/site-packages/rpy2/rinterface/_rinterface.so  | grep /lib/x
	libreadline.so.6 => /lib/x86_64-linux-gnu/libreadline.so.6 (0x00007f21a820f000)
	libtinfo.so.5 => /lib/x86_64-linux-gnu/libtinfo.so.5 (0x00007f21a37cc000)
```
