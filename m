From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem-config: fix capybara-webkit on Darwin
Date: Thu, 16 Aug 2018 17:29:44 +0000
Message-ID: <44098.rc210678964@nixpkgs.nixlore.dev>
In-Reply-To: <44098.rc205253841@nixpkgs.nixlore.dev>
References: <44098@nixpkgs.nixlore.dev> <44098.rc205253841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44098#discussion_r210678964
X-GitHub-Login: LnL7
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

Yeah sorry about the delay, I forgot about it because of a long qt build.

@Mic92 Good point about `CC`/`CXX`, it's probably a similar problem as we've seen with python.
