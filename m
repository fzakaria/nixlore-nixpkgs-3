From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino-mk: init at 1.6.0
Date: Sat, 15 Dec 2018 00:48:48 +0000
Message-ID: <52112.rc241928912@nixpkgs.nixlore.dev>
In-Reply-To: <52112.patch.31c3d157aeb5@nixpkgs.nixlore.dev>
References: <52112@nixpkgs.nixlore.dev> <52112.patch.31c3d157aeb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52112#discussion_r241928912
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-mk/default.nix b/pkgs/development/arduino/arduino-mk/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "1.6.0";
> +  name = "arduino-mk-${version}";
> +
> +  src = fetchgit {
> +    url = "https://github.com/sudar/Arduino-Makefile.git";
> +    rev = "refs/tags/${version}";
> +    sha256 = "0k646nm2n3kji4hp727467z0bicfa67w43ll06mxsdqssnbwgghi";

Looks ilke the proper hash is 0flpl97d2231gp51n3y4qvf3y1l8xzafi1sgpwc305vwc2h4dl2x, but also I recommend using fetchFromGitHub instead. Check this out for how to use it: https://nixos.org/nixpkgs/manual/#sec-sources
