From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 15 Feb 2019 18:55:57 +0000
Message-ID: <51733.rc257351420@nixpkgs.nixlore.dev>
In-Reply-To: <51733.rc257103024@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.rc257103024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r257351420
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/default.nix b/pkgs/applications/virtualization/nvidia-docker/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +with lib; let
> +
> +  glibc-ldconf = (glibc.overrideAttrs (oldAttrs: {
> +    # ldconfig needs help reading libraries that have been patchelf-ed, as the
> +    # .dynstr section is no longer in the first LOAD segment. See also
> +    # https://sourceware.org/bugzilla/show_bug.cgi?id=23964 and
> +    # https://github.com/NixOS/patchelf/issues/44
> +    patches = oldAttrs.patches ++ [ ../../../development/libraries/glibc/ldconfig-patchelf.patch ];

This was the patch submitted because of this PR, but yes it's much better documented. Fixed.
