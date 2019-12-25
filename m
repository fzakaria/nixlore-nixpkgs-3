From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Wed, 25 Dec 2019 18:49:10 +0000
Message-ID: <76420.rc361332557@nixpkgs.nixlore.dev>
In-Reply-To: <76420.rc361201832@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev> <76420.rc361201832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#discussion_r361332557
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -0,0 +1,103 @@
> [...]
> +    multiPkgs = pkgs:
> +      [
> +        # Flutter only use these certificates
> +        (runCommand "fedoracert" { } ''
> +          mkdir -p $out/etc/pki/tls/
> +          ln -s ${cacert}/etc/ssl/certs $out/etc/pki/tls/certs
> +        '')
> +      ];

Can't be patched via flutter code
