From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP - Init Solo5
Date: Sat, 27 Apr 2019 00:08:39 +0000
Message-ID: <25041.rc279134051@nixpkgs.nixlore.dev>
In-Reply-To: <25041.patch.89014bd48d69@nixpkgs.nixlore.dev>
References: <25041@nixpkgs.nixlore.dev> <25041.patch.89014bd48d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25041#discussion_r279134051
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/solo5/default.nix b/pkgs/applications/virtualization/solo5/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchFromGitHub }:
> +  stdenv.mkDerivation { 
> +    name = "solo5";
> +    hardeningDisable = [ "stackprotector" ];
> +    installPhase = ''
> +      PREFIX=$out

Why not use `$out` directly?
And why not use the Makefile's install?
