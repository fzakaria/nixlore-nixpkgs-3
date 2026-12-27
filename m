From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-mpv-shim: support darwin
Date: Sun, 27 Dec 2026 05:53:02 +0000
Message-ID: <604033.rc5064758997@nixpkgs.nixlore.dev>
In-Reply-To: <604033.patch.191c899a4244@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev> <604033.patch.191c899a4244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033#discussion_r5064758997
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227055302.4rLZBoAkxhtA7MTVflEDZ8-DvsnqpamZiAgdK9m63XI@z>

> diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
> @@ -52,7 +69,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
>        --replace-fail '"python-mpv>=' '"mpv>='
>    '';
>  
> -  postInstall = ''
> +  # Install all the icons for the desktop item
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''

```suggestion
  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
```
This also installs the desktop entry and the metainfo, so the comment is inaccurate. None is needed either.
