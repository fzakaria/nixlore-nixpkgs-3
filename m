From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] misc minor cross fixups from @bgamari
Date: Tue, 23 Jan 2018 12:50:59 +0000
Message-ID: <34173.rc163232651@nixpkgs.nixlore.dev>
In-Reply-To: <34173.rc163176604@nixpkgs.nixlore.dev>
References: <34173@nixpkgs.nixlore.dev> <34173.rc163176604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34173#discussion_r163232651
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "lib" ];
>  
> -  nativeBuildInputs = [ perl help2man ];
> +  nativeBuildInputs = [ perl help2man m4 ];

It's certainly possible, and fairly harmless if it isn't. But we can always try without too.
