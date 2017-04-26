From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchdarcs: add SSL_CERT_FILE environment variable
Date: Wed, 26 Apr 2017 22:50:40 +0000
Message-ID: <25251.rc113581092@nixpkgs.nixlore.dev>
In-Reply-To: <25251.rc113561338@nixpkgs.nixlore.dev>
References: <25251@nixpkgs.nixlore.dev> <25251.rc113561338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25251#discussion_r113581092
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdarcs/default.nix b/pkgs/build-support/fetchdarcs/default.nix
> @@ -1,10 +1,13 @@
> [...]
> +{url, rev ? null, context ? null, md5 ? "", sha256 ? ""}:
>  
>  if md5 != "" then
>    throw "fetchdarcs does not support md5 anymore, please use sha256"
>  else
>  stdenv.mkDerivation {
>    name = "fetchdarcs";
> +  SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

FWIW, I just copied over this usage of `SSL_CERT_FILE` from `fetchbower`.
