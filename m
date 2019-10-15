From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monosat: Fix Linux build
Date: Tue, 15 Oct 2019 02:03:39 +0000
Message-ID: <63827.rc334725455@nixpkgs.nixlore.dev>
In-Reply-To: <63827.patch.15dbd8de7c0f@nixpkgs.nixlore.dev>
References: <63827@nixpkgs.nixlore.dev> <63827.patch.15dbd8de7c0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63827#discussion_r334725455
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/monosat/default.nix b/pkgs/applications/science/logic/monosat/default.nix
> @@ -23,7 +23,7 @@ let
>    core = stdenv.mkDerivation {
>      name = "${pname}-${version}";
>      inherit src;
> -    buildInputs = [ cmake zlib gmp jdk8 ];
> +    buildInputs = [ cmake zlib gmp jdk8 git ];

git shouldn't be needed here
* https://github.com/sambayless/monosat/blob/fc2d4adc51b10150473b79646894aee687b6e310/CMakeLists.txt#L22

A flag `-DSHOW_GIT_VERSION=OFF` could be used.

And we fetch from an archive so `.git` isn't available so it doesn't do anything
* https://github.com/sambayless/monosat/blob/fc2d4adc51b10150473b79646894aee687b6e310/CMakeLists.txt#L345
