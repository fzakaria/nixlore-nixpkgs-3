From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL2_{gfx,mixer,net,ttf}: fix Darwin build
Date: Sat, 20 Jan 2018 21:20:49 +0000
Message-ID: <34089.rc162793946@nixpkgs.nixlore.dev>
In-Reply-To: <34089.patch.bd57ec3870ae@nixpkgs.nixlore.dev>
References: <34089@nixpkgs.nixlore.dev> <34089.patch.bd57ec3870ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34089#discussion_r162793946
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL2_gfx/default.nix b/pkgs/development/libraries/SDL2_gfx/default.nix
> @@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
>      sha256 = "16jrijzdp095qf416zvj9gs2fqqn6zkyvlxs5xqybd0ip37cp6yn";
>    };
>  
> +  nativeBuildInputs = stdenv.lib.optional stdenv.isDarwin darwin.libobjc;

Are you sure this should be in `nativeBuildInputs`?
