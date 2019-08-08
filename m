From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.tensorflow: fix hash for gpu build
Date: Thu, 08 Aug 2019 18:12:40 +0000
Message-ID: <66219.rc312175022@nixpkgs.nixlore.dev>
In-Reply-To: <66219.patch.201967725fc2@nixpkgs.nixlore.dev>
References: <66219@nixpkgs.nixlore.dev> <66219.patch.201967725fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66219#discussion_r312175022
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -267,7 +267,7 @@ let
>  
>        # cudaSupport causes fetch of ncclArchive, resulting in different hashes
>        sha256 = if cudaSupport then
> -        "1rbzvir569ch33bpvm47byx954vr80rjnzrbgs4rg3bqww73hr3k"
> +        "1dpfyagcx1p4vzfabsl9v5i75332vv2mhk90897i75k6ciq292qs"

I got a different hash :(
```
hash mismatch in fixed-output derivation '/nix/store/khcwjcxv7l1w2n5w4rxipj0qrpqqy0ma-tensorflow-gpu-1.14.0-deps':
  wanted: sha256:1dpfyagcx1p4vzfabsl9v5i75332vv2mhk90897i75k6ciq292qs
  got:    sha256:1jrf5m1daazwawgvlv0z21qyf1l5aa4l19bfh961pll325xrh76h
cannot build derivation '/nix/store/rc1jhdpgd0wckwqmh5javig2cca419yr-tensorflow-gpu-1.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/djpai7nalflmdmx5cry9z1wizb30ivbg-python3.7-tensorflow-gpu-1.14.0.drv': 1 dependencies couldn't be built
```
```suggestion
        "1jrf5m1daazwawgvlv0z21qyf1l5aa4l19bfh961pll325xrh76h"
```
