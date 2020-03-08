From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanod | nixos/nanod: init at 20.0
Date: Sun, 08 Mar 2020 13:06:34 +0000
Message-ID: <80161.rc389367745@nixpkgs.nixlore.dev>
In-Reply-To: <80161.patch.0e3e6f5507c5@nixpkgs.nixlore.dev>
References: <80161@nixpkgs.nixlore.dev> <80161.patch.0e3e6f5507c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80161#discussion_r389367745
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nanod/default.nix b/pkgs/applications/blockchains/nanod/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  # Use a patch to force dynamic linking
> +  patches = [
> +    ./CMakeLists.txt.patch
> +  ];
> +
> +  cmakeFlags = let
> +    options = {

This abstraction seems a bit overkill, especially for two simple values.
