From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fxlinuxprintutil: init at 1.1.1-1
Date: Mon, 22 Jul 2019 07:39:22 +0000
Message-ID: <65250.rc305708815@nixpkgs.nixlore.dev>
In-Reply-To: <65250.rc305708448@nixpkgs.nixlore.dev>
References: <65250@nixpkgs.nixlore.dev> <65250.rc305708448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65250#discussion_r305708815
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/fxlinuxprintutil/default.nix b/pkgs/misc/cups/drivers/fxlinuxprintutil/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +let
> +  debPlatform =
> +    if stdenv.hostPlatform.system == "x86_64-linux" then "amd64"
> +    else if stdenv.hostPlatform.system == "i686-linux" then "i386"
> +         else throw "Unsupported system: ${stdenv.hostPlatform.system}";
> +in
> +stdenv.mkDerivation rec {
> +  name = "fxlinuxprintutil-${version}";

when `pname` and `version` attributes are present they get concatenated like `${pname}-${version}` to create `name` automagically.
