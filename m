From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klavaro: 3.08 -> 3.09, patch format-string, espeak support
Date: Wed, 04 Sep 2019 01:45:51 +0000
Message-ID: <64488.rc320542730@nixpkgs.nixlore.dev>
In-Reply-To: <64488.rc303210895@nixpkgs.nixlore.dev>
References: <64488@nixpkgs.nixlore.dev> <64488.rc303210895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64488#discussion_r320542730
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/klavaro/default.nix b/pkgs/games/klavaro/default.nix
> @@ -1,17 +1,38 @@
> [...]
> -    sha256 = "0qmvr6d8wshwp0xvk5wbig4vlzxzcxrakhyhd32v8v3s18nhqsrc";
> +    sha256 = "12gml7h45b1w9s318h0d5wxw92h7pgajn2kh57j0ak9saq0yb0wr";
>    };
>  
>    nativeBuildInputs = [ intltool makeWrapper pkgconfig ];
>    buildInputs = [ curl gtk3 ];
>  
> +  patches = [ (builtins.toFile "format-string" ''

Yes, this is mine :).  I like having small patch inline but can of course move to a separate file if preferred?
