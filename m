From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libretro.{melonds,np2kai}: fix loading and darwin build
Date: Sun, 27 Dec 2026 21:31:52 +0000
Message-ID: <608225.rc5068578053@nixpkgs.nixlore.dev>
In-Reply-To: <608225.patch.152a64127fa8@nixpkgs.nixlore.dev>
References: <608225@nixpkgs.nixlore.dev> <608225.patch.152a64127fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608225#discussion_r5068578053
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227213152.AGtP_qzyYv9Ed4ixYacxyT7qulJfsIlLmEGcSiseo3s@z>

> diff --git a/pkgs/by-name/li/libretroPackages/cores/np2kai.nix b/pkgs/by-name/li/libretroPackages/cores/np2kai.nix
> @@ -19,6 +20,10 @@ mkLibretroCore rec {
>      # See https://github.com/AZO234/NP2kai/tags
>      "NP2KAI_VERSION=rev.22"
>      "NP2KAI_HASH=${builtins.substring 0 7 src.rev}"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Defaults to C++11, but std::make_unique needs C++14
> +    "CXX_VER="

Can we make this non-conditional?
