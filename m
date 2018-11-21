From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Wed, 21 Nov 2018 02:43:35 +0000
Message-ID: <50866.rc235237837@nixpkgs.nixlore.dev>
In-Reply-To: <50866@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#discussion_r235237837
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
> @@ -3,8 +3,8 @@
>  stdenv.mkDerivation {
>    inherit src name postInstall;
>  
> -  nativeBuildInputs = [unzip];
> -  propagatedNativeBuildInputs = [ findXMLCatalogs ];
> +  nativeBuildInputs = [ unzip ];
> +  propagatedBuildInputs = [ findXMLCatalogs ];

This is a actually a bug I think. "propagatedNativeBuildInputs" should be correct. Will have a fix soon hopefully.
