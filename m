From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3d: unbreak via stdenv -> gcc8Stdenv
Date: Thu, 13 Feb 2020 21:43:18 +0000
Message-ID: <80046.r358572768@nixpkgs.nixlore.dev>
In-Reply-To: <80046@nixpkgs.nixlore.dev>
References: <80046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80046#pullrequestreview-358572768
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you mark this as broken on aarch64-linux?
AFAICT, it's never built there https://hydra.nixos.org/job/nixpkgs/trunk/c3d.aarch64-linux/all.
```
meta = {
  ...
  broken = stdenv.isAarch64;
};
```
A comment with the error would be cool too.
```
/build/git-3453f61/itkextras/OneDimensionalInPlaceAccumulateFilter.txx:311:10: fatal error: xmmintrin.h: No such file or directory
 #include <xmmintrin.h>
```
^ it seems it can't find a header that's in gcc on that platform.
