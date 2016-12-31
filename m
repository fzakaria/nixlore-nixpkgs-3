From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makerpm: init at 1.0
Date: Sat, 31 Dec 2016 12:30:00 +0000
Message-ID: <21529.rc94273033@nixpkgs.nixlore.dev>
In-Reply-To: <21529.patch.4073aaa7e19d@nixpkgs.nixlore.dev>
References: <21529@nixpkgs.nixlore.dev> <21529.patch.4073aaa7e19d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21529#discussion_r94273033
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/makerpm/default.nix b/pkgs/development/tools/makerpm/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, zlib, libarchive, openssl }: 
> +
> +stdenv.mkDerivation { 
> +  name = "makerpm-1.0";
> +  version = "1.0";
> +
> +  builder = ./builder.sh;

I don't really see a reason to use a builder here, instead of [overriding the installPhase](http://nixos.org/nixpkgs/manual/#sec-using-stdenv).
