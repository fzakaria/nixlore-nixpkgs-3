From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typora: 0.9.64 -> 0.9.65
Date: Thu, 28 Feb 2019 18:20:27 +0000
Message-ID: <56533.rc261322028@nixpkgs.nixlore.dev>
In-Reply-To: <56533.patch.5da7ee19e0b0@nixpkgs.nixlore.dev>
References: <56533@nixpkgs.nixlore.dev> <56533.patch.5da7ee19e0b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56533#discussion_r261322028
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/typora/default.nix b/pkgs/applications/editors/typora/default.nix
> @@ -15,16 +15,12 @@ stdenv.mkDerivation rec {
>  
>    unpackPhase = "dpkg-deb -x $src .";
>  
> -  dontWrapGApps = true;

Not disabling this will produce two wrappers, that's why I inject `gappsWrappersArgs[@]` below.

However I was doing the wrapping in the wrong phase, and should be in `postFixup`.
Think that will fix the crash.
