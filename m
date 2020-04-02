From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Thu, 02 Apr 2020 01:20:33 +0000
Message-ID: <61253.rc402000220@nixpkgs.nixlore.dev>
In-Reply-To: <61253.rc401310715@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.rc401310715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r402000220
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/deeplabcut/default.nix b/pkgs/applications/science/machine-learning/deeplabcut/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  opencv3Ffmpeg = opencv3.override {enableFfmpeg = true;};
> +        
> +  pythonOverrides = python-self: python-super: {
> +    # openblas does not work https://github.com/AlexEMG/DeepLabCut/issues/637#issuecomment-606893058
> +    numpy = python-super.numpy.override { blas = mkl; };
> +    # imgaug test stalls...
> +    imgaug = python-super.imgaug.overrideAttrs (old:{
> +      doInstallCheck = false;

I can't reproduce the issue:
```nix
with import <nixpkgs> { overlays = []; config = {}; };

let
   pythonOverrides = python-self: python-super: {
     # openblas does not work https://github.com/AlexEMG/DeepLabCut/issues/637#issuecomment-606893058
     numpy = python-super.numpy.override { blas = mkl; };

     # imgaug test stalls...
     imgaug = python-super.imgaug.overrideAttrs (old:{
name = "imgaug-that-doesnt-stall";
     #  doInstallCheck = false;
     });

     opencv3 = python-super.toPythonModule (opencv3.override {
       enablePython = true;
       enableFfmpeg = true;
       pythonPackages = python-self;
     });
   };

   python = python3.override {
     packageOverrides = pythonOverrides;
   };
   py = python.pkgs;
 in
py.imgaug
```
```
 % NIXPKGS_ALLOW_UNFREE=1 nix-build /tmp/test.nix -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/a42fbd6210dca824ed8cf6c0f2911c4964f35c4b.tar.gz
/nix/store/nwbw3bahv4yzsqx1hdyzbdbarsg6fw90-imgaug-that-doesnt-stall
```
