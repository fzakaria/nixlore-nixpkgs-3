From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: add OpenImageDenoise support
Date: Tue, 17 Mar 2020 21:02:22 +0000
Message-ID: <82736.rc393968558@nixpkgs.nixlore.dev>
In-Reply-To: <82736.patch.3c54b996ca16@nixpkgs.nixlore.dev>
References: <82736@nixpkgs.nixlore.dev> <82736.patch.3c54b996ca16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82736#discussion_r393968558
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -7,6 +7,7 @@
>  , jackaudioSupport ? false, libjack2
>  , cudaSupport ? config.cudaSupport or false, cudatoolkit
>  , colladaSupport ? true, opencollada
> +, denoiseSupport ? true, openimagedenoise

Instead of adding a new option, why not just compile with `openimagedenoise` unconditionally? The impact on the closure size is not that big:
```
before:
/nix/store/ad9c14dbyb8njkywaxzsyaj3n2yfpsgk-blender-2.82a        547.0M
after:
/nix/store/78cmqhwpsgvw7yx1kaqksx5y1rn1795h-blender-2.82a        592.7M
```

One can always use an override `blender = blender.override { openimagedenoise = null; }` to disable it.
