From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 15 Feb 2019 04:44:16 +0000
Message-ID: <51733.rc257103024@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r257103024
X-GitHub-Login: infinisil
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

Ah so the patch is from https://sourceware.org/bugzilla/attachment.cgi?id=11444&action=diff

You should then use `fetchpatch` instead of adding it as a file.
