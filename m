From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use NIX_SSL_CERT_FILE for crypto/x509
Date: Mon, 20 Mar 2017 15:09:13 +0000
Message-ID: <24058.rc106925773@nixpkgs.nixlore.dev>
In-Reply-To: <24058.rc106921324@nixpkgs.nixlore.dev>
References: <24058@nixpkgs.nixlore.dev> <24058.rc106921324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24058#discussion_r106925773
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.7.nix b/pkgs/development/compilers/go/1.7.nix
> @@ -116,7 +116,7 @@ stdenv.mkDerivation rec {
>        })
>      ];
>  
> -  SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +  NIX_SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

Yeah, it's unclear to me why Go would need a certificate bundle at build time. Is it going to download something via https?
