From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] liblo: 0.35 -> 0.36
Date: Wed, 09 Dec 2026 16:32:26 +0000
Message-ID: <599679.rc4859968954@nixpkgs.nixlore.dev>
In-Reply-To: <599679.patch.9c60043bb52c@nixpkgs.nixlore.dev>
References: <599679@nixpkgs.nixlore.dev> <599679.patch.9c60043bb52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599679#discussion_r4859968954
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209163226.-tALU2MKArfc9SGzqkczrn6SpwPy8JkneZ_GsNipCdQ@z>

> diff --git a/pkgs/by-name/li/liblo/package.nix b/pkgs/by-name/li/liblo/package.nix
> @@ -1,31 +1,40 @@
> [...]
> -    maintainers = [ ];
> -    platforms = with lib.platforms; linux ++ darwin;
> +    description = "Lightweight library for Open Sound Control (OSC)";
> +    homepage = "https://liblo.sourceforge.net/";
> +    changelog = "https://github.com/radarsat1/liblo/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.lgpl21Plus;
> +    maintainers = with lib.maintainers; [ iamanaws ];
> +    platforms = with lib.platforms; unix ++ windows;

On other reviews, I've been warned you should confirm you can build on all of these platforms before extending what platforms are supported. There was a darwin failure further downstream, are you sure other UNIXes won't have similar issues? If you don't have a bunch of virtual machines on hand could you at least test windows?
