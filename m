From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gem-config: add ethon
Date: Tue, 20 Feb 2018 10:19:19 +0000
Message-ID: <35203.rc169272549@nixpkgs.nixlore.dev>
In-Reply-To: <35203.rc169245527@nixpkgs.nixlore.dev>
References: <35203@nixpkgs.nixlore.dev> <35203.rc169245527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35203#discussion_r169272549
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -87,6 +87,14 @@ in
> [...]
>      '';
>    };
> +  
> +  ethon = attrs: {
> +    dontBuild = false;
> +    postPatch = ''
> +      substituteInPlace lib/ethon/curls/settings.rb \
> +        --replace "libcurl" "${curl.out}/lib/libcurl.so"

`stdenv.hostPlatform.extensions.sharedLibrary` would contain the correct extension in this case.
