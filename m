From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imgaug: 0.3.0-patch
Date: Thu, 19 Dec 2019 19:08:15 +0000
Message-ID: <67494.rc360026634@nixpkgs.nixlore.dev>
In-Reply-To: <67494.patch.a9336e4c28c2@nixpkgs.nixlore.dev>
References: <67494@nixpkgs.nixlore.dev> <67494.patch.a9336e4c28c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67494#discussion_r360026634
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgaug/default.nix b/pkgs/development/python-modules/imgaug/default.nix
> @@ -1,30 +1,54 @@
> [...]
>  
>    meta = with stdenv.lib; {
>      homepage = https://github.com/aleju/imgaug;
>      description = "Image augmentation for machine learning experiments";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ cmcdragonkai ];
> -    broken = true; # opencv-python bindings aren't available yet, and look non-trivial
> +    maintainers = with maintainers; [ cmcdragonkai rakesh4g ];

```suggestion
    maintainers = with maintainers; [ cmcdragonkai rakesh4g ];
    platforms = platforms.linux;
```
looks like darwin has odd behavior:
```
Current thread 0x0000700003d9d000 (most recent call first):
  File "/private/tmp/nix-build-python3.7-imgaug-0.3.0.drv-0/imgaug-c3d99a420efc45652a1264920dc20378a54b1325/imgaug/augmenters/blur.py", line 262 in blur_gaussian_
  File "/private/tmp/nix-build-python3.7-imgaug-0.3.0.drv-0/imgaug-c3d99a420efc45652a1264920dc20378a54b1325/imgaug/augmenters/blur.py", line 466 in _augment_batch
  File "/private/tmp/nix-build-python3.7-imgaug-0.3.0.drv-0/imgaug-c3d99a420efc45652a1264920dc20378a54b1325/imgaug/augmenters/meta.py", line 606 in augment_batch
  File "/private/tmp/nix-build-python3.7-imgaug-0.3.0.drv-0/imgaug-c3d99a420efc45652a1264920dc20378a54b1325/imgaug/multicore.py", line 506 in _Pool_worker
  File "/private/tmp/nix-build-python3.7-imgaug-0.3.0.drv-0/imgaug-c3d99Fatal Python error: Segmentation fault
```
