From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 27 Aug 2021 15:52:51 +0000
Message-ID: <66415.rc697548481@nixpkgs.nixlore.dev>
In-Reply-To: <66415.rc696459765@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.rc696459765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r697548481
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blitz/default.nix b/pkgs/development/libraries/blitz/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    ++ optional enablePadding "--enable-array-length-padding"
> +    ++ optional enableSerialization "--enable-serialization"
> +    ++ optionals (boost != null) [
> +      "--with-boost=${boost.dev}"
> +      "--with-boost-libdir=${boost.out}/lib"
> +    ]
> +    ++ optional stdenv.is64bit "--enable-64bit"
> +    ;

If boost is never null we don't need to wrap it in `optionals` either, so I've moved the boost flags up into the non-optional part.
