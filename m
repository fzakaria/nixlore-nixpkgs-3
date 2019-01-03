From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] handbrake: 1.1.2 -> 1.2.0
Date: Thu, 03 Jan 2019 14:41:54 +0000
Message-ID: <52453.rc245019234@nixpkgs.nixlore.dev>
In-Reply-To: <52453.rc244903546@nixpkgs.nixlore.dev>
References: <52453@nixpkgs.nixlore.dev> <52453.rc244903546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52453#discussion_r245019234
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -1,72 +1,70 @@
> [...]
> +                 libgudev ? null,
> +                 hicolor-icon-theme ? null,
>    useFdk ? false, fdk_aac ? null
>  }:
>  
> +let
> +
> +  nv-codec-headers = callPackage ../../../development/libraries/ffmpeg-full/nv-codec-headers.nix { };

Because there is no such package? Or a longer explanation is:

It is declared in `pkgs/development/libraries/ffmpeg-full/nv-codec-headers.nix`
Not declared at top level, that is why, I think, there is no attribute.

Since `nv-codec-headers` used solely only in FFMpeg-full internally and also become required for building HandBrake:
```
../libhb/nvenc_common.c:13:10: fatal error: ffnvcodec/nvEncodeAPI.h: No such file or directory
 #include <ffnvcodec/nvEncodeAPI.h>
          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [../libhb/module.rules:12: libhb/nvenc_common.o] Error 1
```
That is why I used `nv-codec-headers` the way FFMpeg-full solely uses it, by directly calling a package.
