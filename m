From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monosat: Fix Linux build
Date: Thu, 27 Jun 2019 19:07:50 +0000
Message-ID: <63827.rc298326910@nixpkgs.nixlore.dev>
In-Reply-To: <63827.patch.15dbd8de7c0f@nixpkgs.nixlore.dev>
References: <63827@nixpkgs.nixlore.dev> <63827.patch.15dbd8de7c0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63827#discussion_r298326910
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/monosat/default.nix b/pkgs/applications/science/logic/monosat/default.nix
> @@ -20,10 +20,12 @@ let
> [...]
>  
> +  # The CMake build is set up to build both shared and static libraries, so
> +  # both shared and static libraries are needed as dependencies.
>    core = stdenv.mkDerivation rec {
>      name = "${pname}-${version}";
>      inherit src;
> -    buildInputs = [ cmake zlib gmp jdk8 ];
> +    buildInputs = [ cmake zlib zlib.static gmp-static jdk8 git ];

It looks like you've removed the dynamic gmp dependency. Does the dynamic library still get built?
