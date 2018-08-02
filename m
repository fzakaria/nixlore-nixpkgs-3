From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add missing licenses
Date: Thu, 02 Aug 2018 20:31:30 +0000
Message-ID: <44358.rc207363556@nixpkgs.nixlore.dev>
In-Reply-To: <44358.patch.0fa1ffd17f0f@nixpkgs.nixlore.dev>
References: <44358@nixpkgs.nixlore.dev> <44358.patch.0fa1ffd17f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44358#discussion_r207363556
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -2526,6 +2526,7 @@ let
>      nativeBuildInputs = [ pkgconfig ];
>      buildInputs = [ libX11 xproto ];
>      meta.platforms = stdenv.lib.platforms.unix;
> +    meta.license = stdenv.lib.licenses.mit;

This one is generated. You have to edit overrides.nix here: https://github.com/NixOS/nixpkgs/blob/274f091b9531bb1efc446c3f05be91d5ebca372f/pkgs/servers/x11/xorg/overrides.nix#L37
