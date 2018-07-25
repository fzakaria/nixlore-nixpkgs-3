From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem-config: fix capybara-webkit on Darwin
Date: Wed, 25 Jul 2018 22:56:31 +0000
Message-ID: <44098.rc205286696@nixpkgs.nixlore.dev>
In-Reply-To: <44098.rc205253841@nixpkgs.nixlore.dev>
References: <44098@nixpkgs.nixlore.dev> <44098.rc205253841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44098#discussion_r205286696
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -69,7 +69,8 @@ in
>    };
>  
>    capybara-webkit = attrs: {
> -    buildInputs = [ qt48 ];
> +    buildInputs = [ qt48 ] ++ stdenv.lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Cocoa ];
> +    NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";

Seems to be required in more places than just here: 
https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nix_cflags_compile+isdarwin+libcxx&type=
