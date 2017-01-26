From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.4.5 -> 0.5.2
Date: Thu, 26 Jan 2017 09:05:19 +0000
Message-ID: <22168.rc97952119@nixpkgs.nixlore.dev>
In-Reply-To: <22168.rc97949964@nixpkgs.nixlore.dev>
References: <22168@nixpkgs.nixlore.dev> <22168.rc97949964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22168#discussion_r97952119
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -42,19 +42,19 @@ in stdenv.mkDerivation rec {
>    ];
>  
>    installPhase = ''
> -    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" Rambox
> -    patchelf --set-rpath "$out/share/rambox:${stdenv.lib.makeLibraryPath deps}" Rambox
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" rambox

Yeah, noticed that a moment later, too.
I added the changed "exec" line.
