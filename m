From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bullet: darwin compatibility
Date: Fri, 04 Nov 2016 21:10:52 +0000
Message-ID: <20111.rc86633085@nixpkgs.nixlore.dev>
In-Reply-To: <20111.patch.7b84331f22ab@nixpkgs.nixlore.dev>
References: <20111@nixpkgs.nixlore.dev> <20111.patch.7b84331f22ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20111#discussion_r86633085
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bullet/default.nix b/pkgs/development/libraries/bullet/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, cmake, mesa, freeglut }:
> +{ stdenv, fetchFromGitHub, cmake, mesa, freeglut, darwin }:

I prefer to inherit the frameworks into the callPackage scope instead of using the `darwin` attribute directly.
