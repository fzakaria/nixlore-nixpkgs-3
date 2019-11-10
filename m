From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Sun, 10 Nov 2019 12:46:14 +0000
Message-ID: <73151.rc344490023@nixpkgs.nixlore.dev>
In-Reply-To: <73151.patch.a266c6c3b991@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.patch.a266c6c3b991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r344490023
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -268,4 +273,11 @@ in {
> [...]
>      extraPatches = optional stdenv.isDarwin ./php73-darwin-isfinite.patch;
>    };
> +
> +  php74 = generic {
> +    version = "7.4.0RC5";
> +    sha256 = "1qcnm12b7wgs4i9i0gqa8ff3469wnxjf354jv8kwcakgw2pk57rj";
> +
> +    extraPatches = [ ./php74-bug-78788.patch ];

Could you add a comment describing why is this path necessary and link to its source?
