From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ogre: 1.10.11 -> 1.11.5
Date: Sun, 24 Feb 2019 23:13:11 +0000
Message-ID: <56317.rc259646873@nixpkgs.nixlore.dev>
In-Reply-To: <56317.patch.3298c38a6dc9@nixpkgs.nixlore.dev>
References: <56317@nixpkgs.nixlore.dev> <56317.patch.3298c38a6dc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56317#discussion_r259646873
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
> @@ -30,6 +39,7 @@ stdenv.mkDerivation {
>       libX11 libXmu libSM pkgconfig
>       libXxf86vm libICE
>       libXrender
> +     unzip

This is a buildNative input — which probably also explains the problem with unpack hook not working.
