From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infra-arcana: init at rev e50a5ff4
Date: Sat, 22 Aug 2020 16:32:05 +0000
Message-ID: <88455.rc475107054@nixpkgs.nixlore.dev>
In-Reply-To: <88455.patch.3ddb5c4ebf9a@nixpkgs.nixlore.dev>
References: <88455@nixpkgs.nixlore.dev> <88455.patch.3ddb5c4ebf9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88455#discussion_r475107054
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/infra-arcana/default.nix b/pkgs/games/infra-arcana/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitLab, cmake, SDL2, SDL2_image, SDL2_mixer }:
> +
> +stdenv.mkDerivation {
> +	name = "infra-arcana";
> +	builder = ./build.sh;

why don't you just define a buildPhase instead of an extra shellscript?
