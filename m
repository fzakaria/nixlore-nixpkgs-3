From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-runners: init at 0c0b369
Date: Fri, 27 Nov 2020 09:43:37 +0000
Message-ID: <84068.rc531488224@nixpkgs.nixlore.dev>
In-Reply-To: <84068.rc531473439@nixpkgs.nixlore.dev>
References: <84068@nixpkgs.nixlore.dev> <84068.rc531473439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84068#discussion_r531488224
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

Also, instead of having just a `name`, packages should nowadays have a `pname` and a `version` (https://github.com/NixOS/nixpkgs/issues/103997)
