From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imgaug: 0.3.0-patch
Date: Fri, 20 Dec 2019 00:59:01 +0000
Message-ID: <67494.c567742836@nixpkgs.nixlore.dev>
In-Reply-To: <67494@nixpkgs.nixlore.dev>
References: <67494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67494#issuecomment-567742836
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe those Darwin problems are the same as NixOS problems until imgaug maintainers disabled those tests on NixOS platform. But not on Mac.

On 20 December 2019 06:08:30 GMT+11:00, Jon <notifications@github.com> wrote:
>jonringer commented on this pull request.
>
>
>
>>
>   meta = with stdenv.lib; {
>     homepage = https://github.com/aleju/imgaug;
>   description = "Image augmentation for machine learning experiments";
>     license = licenses.mit;
>-    maintainers = with maintainers; [ cmcdragonkai ];
>-    broken = true; # opencv-python bindings aren't available yet, and
>look non-trivial
>+    maintainers = with maintainers; [ cmcdragonkai rakesh4g ];
>
>```suggestion
>    maintainers = with maintainers; [ cmcdragonkai rakesh4g ];
>    platforms = platforms.linux;
>```
>looks like darwin has odd behavior:
>```
>Current thread 0x0000700003d9d000 (most recent call first):
>File
>"/private/tmp/nix-build-python3.7-imgaug-0.3.0.drv-0/imgaug-c3d99a420efc45652a1264920dc20378a54b1325/imgaug/augmenters/blur.py",
>line 262 in blur_gaussian_
>File
>"/private/tmp/nix-build-python3.7-imgaug-0.3.0.drv-0/imgaug-c3d99a420efc45652a1264920dc20378a54b1325/imgaug/augmenters/blur.py",
>line 466 in _augment_batch
>File
>"/private/tmp/nix-build-python3.7-imgaug-0.3.0.drv-0/imgaug-c3d99a420efc45652a1264920dc20378a54b1325/imgaug/augmenters/meta.py",
>line 606 in augment_batch
>File
>"/private/tmp/nix-build-python3.7-imgaug-0.3.0.drv-0/imgaug-c3d99a420efc45652a1264920dc20378a54b1325/imgaug/multicore.py",
>line 506 in _Pool_worker
>File
>"/private/tmp/nix-build-python3.7-imgaug-0.3.0.drv-0/imgaug-c3d99Fatal
>Python error: Segmentation fault
>```
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/67494#pullrequestreview-334868800

--
Sent from my Android device with K-9 Mail. Please excuse my brevity.
