From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] sapmachine: init at 13.0.1
Date: Tue, 19 Nov 2019 18:48:51 +0000
Message-ID: <72385.rc348104456@nixpkgs.nixlore.dev>
In-Reply-To: <72385.patch.7c6c457be23b@nixpkgs.nixlore.dev>
References: <72385@nixpkgs.nixlore.dev> <72385.patch.7c6c457be23b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72385#discussion_r348104456
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sapmachine/default.nix b/pkgs/development/compilers/sapmachine/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +let
> +  version = "13.0.1";
> +
> +  sha256_linux = "21b2a4d3d80bb8434235e9416d347967ca4714e1c54e49136e739b8447c87e56";
> +  sha256_darwin = "f0111c1cba6d1b1042724df7d28f2a274981bd90fbfe6c940ca5cc9ceddd8825";
> +
> +  platform = if stdenv.isDarwin then "osx" else "linux";

you can move all this attributes inside the derivation
