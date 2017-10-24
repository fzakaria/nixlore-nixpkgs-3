From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk : init at 2.0.3
Date: Tue, 24 Oct 2017 07:26:34 +0000
Message-ID: <30750.rc146472242@nixpkgs.nixlore.dev>
In-Reply-To: <30750.patch.6b1b8487df4c@nixpkgs.nixlore.dev>
References: <30750@nixpkgs.nixlore.dev> <30750.patch.6b1b8487df4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30750#discussion_r146472242
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +let
> +  rpath = stdenv.lib.makeLibraryPath [ stdenv.cc.cc libunwind libuuid icu openssl zlib curl ];
> +  version = "2.0.3";
> +in
> +  stdenv.mkDerivation rec {
> +    name = "dotnet-sdk-${version}";
> +    src = fetchTarball "https://dotnetcli.azureedge.net/dotnet/Sdk/2.0.3-servicing-007037/dotnet-sdk-2.0.3-servicing-007037-linux-x64.tar.gz";

This should use some fixed output abstraction, `fetchurl` is probably most appropriate.
