From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk222x: init at 2.22.2
Date: Tue, 09 Oct 2018 19:37:06 +0000
Message-ID: <47949.rc223835291@nixpkgs.nixlore.dev>
In-Reply-To: <47949.patch.928992019361@nixpkgs.nixlore.dev>
References: <47949@nixpkgs.nixlore.dev> <47949.patch.928992019361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47949#discussion_r223835291
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12541,6 +12541,13 @@ with pkgs;
>      stdenv = overrideCC stdenv gcc6;
>    };
>  
> +  webkitgtk222x = callPackage ../development/libraries/webkitgtk/2.22.nix {
> +    harfbuzz = harfbuzzFull;
> +    inherit (gst_all_1) gst-plugins-base gst-plugins-bad;
> +    stdenv = overrideCC stdenv gcc6;

have you tried using a newer GCC?
