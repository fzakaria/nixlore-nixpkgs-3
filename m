From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Sat, 20 Oct 2018 21:49:27 +0000
Message-ID: <48286.rc226841501@nixpkgs.nixlore.dev>
In-Reply-To: <48286.patch.7a03d2d65f5f@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev> <48286.patch.7a03d2d65f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#discussion_r226841501
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/axoloti/default.nix b/pkgs/applications/audio/axoloti/default.nix
> @@ -20,7 +21,7 @@ stdenv.mkDerivation rec {
>      sha256 = "0lb5s8pkj80mqhsy47mmq0lqk34s2a2m3xagzihalvabwd0frhlj";
>    };
>  
> -  buildInputs = [ makeWrapper unzip gcc-arm-embedded dfu-util-axoloti jdk ant libfaketime ];
> +  buildInputs = [ makeWrapper unzip gcc-arm-embedded binutils-arm-embedded dfu-util-axoloti jdk ant libfaketime ];

Some of these should be nativeBuildInputs but whatever, one problem at a time :)
