From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libretro.{melonds,np2kai}: fix loading and darwin build
Date: Sun, 27 Dec 2026 21:47:00 +0000
Message-ID: <608225.rc5068639049@nixpkgs.nixlore.dev>
In-Reply-To: <608225.rc5068578053@nixpkgs.nixlore.dev>
References: <608225@nixpkgs.nixlore.dev> <608225.rc5068578053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608225#discussion_r5068639049
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretroPackages/cores/np2kai.nix b/pkgs/by-name/li/libretroPackages/cores/np2kai.nix
> @@ -19,6 +20,10 @@ mkLibretroCore rec {
>      # See https://github.com/AZO234/NP2kai/tags
>      "NP2KAI_VERSION=rev.22"
>      "NP2KAI_HASH=${builtins.substring 0 7 src.rev}"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Defaults to C++11, but std::make_unique needs C++14
> +    "CXX_VER="

That works, I tried and it is already empty on linux so it is better to make this non-conditional. Done, thanks!
