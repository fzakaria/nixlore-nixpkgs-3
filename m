From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plplot: init at 5.15.0
Date: Fri, 06 Dec 2019 18:52:43 +0000
Message-ID: <74989.rc354980068@nixpkgs.nixlore.dev>
In-Reply-To: <74989.patch.e85fe01325f5@nixpkgs.nixlore.dev>
References: <74989@nixpkgs.nixlore.dev> <74989.patch.e85fe01325f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74989#discussion_r354980068
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/plplot/default.nix b/pkgs/development/libraries/plplot/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchzip, cmake }:
> +
> +let pname = "plplot"; in

Don't use `pname` like that. You don't even need the `let <>; in` syntax here. Just put the `pname` inside the `mkDerivation`.
