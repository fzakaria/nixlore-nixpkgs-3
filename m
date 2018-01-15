From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yajl: small clean up
Date: Mon, 15 Jan 2018 09:28:14 +0000
Message-ID: <33872.rc161464321@nixpkgs.nixlore.dev>
In-Reply-To: <33872.patch.4340ee75fecf@nixpkgs.nixlore.dev>
References: <33872@nixpkgs.nixlore.dev> <33872.patch.4340ee75fecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33872#discussion_r161464321
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yajl/default.nix b/pkgs/development/libraries/yajl/default.nix
> @@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
>      sha256 = "0f6yrjc05aa26wfi7lqn2gslm19m6rm81b30ksllpkappvh162ji";
>    };
>  
> -  buildInputs = [ cmake ruby ];
> +  nativeBuildInputs = [ cmake ];

You should also remove ruby from the function arguments.
