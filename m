From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino-mk: init at 1.6.0
Date: Sat, 15 Dec 2018 19:44:39 +0000
Message-ID: <52112.rc241958826@nixpkgs.nixlore.dev>
In-Reply-To: <52112.patch.31c3d157aeb5@nixpkgs.nixlore.dev>
References: <52112@nixpkgs.nixlore.dev> <52112.patch.31c3d157aeb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52112#discussion_r241958826
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-mk/default.nix b/pkgs/development/arduino/arduino-mk/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.6.0";
> +  name = "arduino-mk-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner  = "sudar";
> +    repo   = "Arduino-Makefile";
> +    rev    = "${version}";
> +    sha256 = "0flpl97d2231gp51n3y4qvf3y1l8xzafi1sgpwc305vwc2h4dl2x";

This hash won't be valid for fetchFromGitHub, change a character in it, like the l2x to l3x, and try building to get the correct hash.
