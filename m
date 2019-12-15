From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] barrier: add openssl runtime dependency
Date: Sun, 15 Dec 2019 00:04:23 +0000
Message-ID: <75490.rc357945178@nixpkgs.nixlore.dev>
In-Reply-To: <75490.patch.d90a97c620ad@nixpkgs.nixlore.dev>
References: <75490@nixpkgs.nixlore.dev> <75490.patch.d90a97c620ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75490#discussion_r357945178
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/barrier/default.nix b/pkgs/applications/misc/barrier/default.nix
> @@ -14,11 +15,16 @@ mkDerivation rec {
>    };
>  
>    buildInputs = [ cmake curl xorg.libX11 xorg.libXext xorg.libXtst avahiWithLibdnssdCompat qtbase ];

Could you also move `cmake` to nativeBuildInputs please? It's only needed at build time.
