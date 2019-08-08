From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.tensorflow: fix hash for gpu build
Date: Thu, 08 Aug 2019 19:06:16 +0000
Message-ID: <66219.rc312197907@nixpkgs.nixlore.dev>
In-Reply-To: <66219.rc312175022@nixpkgs.nixlore.dev>
References: <66219@nixpkgs.nixlore.dev> <66219.rc312175022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66219#discussion_r312197907
X-GitHub-Login: averelld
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

Ok, now I also get the same hash as you do, maybe it's updated a lot or impure. Also,
```-r--r--r-- 1 root root 3413 Jan  1  1970 /nix/store/khcwjcxv7l1w2n5w4rxipj0qrpqqy0ma-tensorflow-gpu-1.14.0-deps/aws/aws-cpp-sdk-acm/include/aws/acm/model/Tag.h```
so maybe you ran out of disk-space or something? Either way it seems this is not a stable hash. We could commit it now, or close, but it'll probably break again I guess.
People who need it can still go with tensorflow-bin so it's probably not urgent.
