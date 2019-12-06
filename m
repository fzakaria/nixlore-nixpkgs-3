From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plplot: init at 5.15.0
Date: Fri, 06 Dec 2019 18:55:53 +0000
Message-ID: <74989.rc354981357@nixpkgs.nixlore.dev>
In-Reply-To: <74989.patch.e85fe01325f5@nixpkgs.nixlore.dev>
References: <74989@nixpkgs.nixlore.dev> <74989.patch.e85fe01325f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74989#discussion_r354981357
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/plplot/default.nix b/pkgs/development/libraries/plplot/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +let pname = "plplot"; in
> +
> +stdenv.mkDerivation rec {
> +  inherit pname;
> +  version = "5.15.0";
> +
> +  src = fetchzip {
> +    url = "https://downloads.sourceforge.net/project/${pname}/${pname}/${version}%20Source/${pname}-${version}.tar.gz";

Here is where `pname` becomes useful..
