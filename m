From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: increase parallelism on aarch64
Date: Thu, 23 Jan 2020 07:40:10 +0000
Message-ID: <78347.c577552986@nixpkgs.nixlore.dev>
In-Reply-To: <78347@nixpkgs.nixlore.dev>
References: <78347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78347#issuecomment-577552986
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildCores = 2` seems a bit excessive to me, but in any case the combination of these two is very bad.  There are also a few other packages that often time out on aarch64 Hydra, e.g. [ghc](https://hydra.nixos.org/job/nixpkgs/trunk/ghc.aarch64-linux).

If we were going for minimalistic chromium changes, perhaps I'd do
```diff
-($NIX_BUILD_CORES+1) / 2
+ $NIX_BUILD_CORES/2  + 1
```
(regardless of platform).  This function seems to have a bit more suitable properties.
