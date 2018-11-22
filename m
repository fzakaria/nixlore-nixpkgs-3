From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sky: init at 2.1.7369
Date: Thu, 22 Nov 2018 10:06:39 +0000
Message-ID: <50911.rc235666040@nixpkgs.nixlore.dev>
In-Reply-To: <50911.patch.c1e95a3efb89@nixpkgs.nixlore.dev>
References: <50911@nixpkgs.nixlore.dev> <50911.patch.c1e95a3efb89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50911#discussion_r235666040
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/sky/default.nix b/pkgs/applications/networking/instant-messengers/sky/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    src = fetchurl{
> +      url = http://www.ijg.org/files/jpegsrc.v8d.tar.gz;
> +      sha256 = "1cz0dy05mgxqdgjf52p54yxpyy95rgl30cnazdrfmw7hfca9n0h0";
> +    };
> +  });
> +in
> +stdenv.mkDerivation rec {
> +  version = "2.1.7300.1";

If you split `2.1.7300` and `1` into separate variables, and interpolated them here, it would make construction of the URL much easier.
