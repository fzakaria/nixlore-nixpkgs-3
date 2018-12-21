From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: Enable the --ignore-case patch
Date: Fri, 21 Dec 2018 19:08:33 +0000
Message-ID: <52630.rc243667359@nixpkgs.nixlore.dev>
In-Reply-To: <52630.rc243658323@nixpkgs.nixlore.dev>
References: <52630@nixpkgs.nixlore.dev> <52630.rc243658323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52630#discussion_r243667359
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
> @@ -15,8 +16,9 @@ stdenv.mkDerivation rec {
>  
>    patchesSrc = base.upstreamPatchTarball;
>  
> -  srcs = [mainSrc] ++ stdenv.lib.optional enableCopyDevicesPatch patchesSrc;
> -  patches = stdenv.lib.optional enableCopyDevicesPatch "./patches/copy-devices.diff";
> +  srcs = [mainSrc patchesSrc];
> +  patches = stdenv.lib.optional enableCopyDevicesPatch "./patches/copy-devices.diff"
> +    ++ stdenv.lib.optional enableIgnoreCasePatch "./patches/ignore-case.diff";

It's a so-called "maintained patch". So it should keep working, it just won't be applied.

Which, yes, is a little worrying. I don't know why they're doing it that way, and there are no hints in the diff itself. To quote:
```
This adds the --ignore-case option, which makes rsync compare filenames
in a case-insensitive manner.

To use this patch, run these commands for a successful build:

    patch -p1 <patches/ignore-case.diff
    ./configure                            (optional if already run)
    make

TODO:

 - Make this code handle multibyte character encodings, and honor the
   --iconv setting when converting case.

based-on: d73762eea3f15f2c56bb3fa9394ad1883c25c949
```
That's all
