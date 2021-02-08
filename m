From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-runners: init at 0c0b369
Date: Mon, 08 Feb 2021 08:19:00 +0000
Message-ID: <84068.rc571850566@nixpkgs.nixlore.dev>
In-Reply-To: <84068.rc531473439@nixpkgs.nixlore.dev>
References: <84068@nixpkgs.nixlore.dev> <84068.rc531473439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84068#discussion_r571850566
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala-runners/default.nix b/pkgs/development/compilers/scala-runners/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, jre, coursier }:
> +
> +let 
> +  name = "scala-runners";
> +  owner = "dwijnand";
> +in stdenv.mkDerivation {
> +  inherit name;

there's no clear consensus on how to version packages where upstream doesn't use tags (#100833), using the (short) git tag seems ok to me in this case.
