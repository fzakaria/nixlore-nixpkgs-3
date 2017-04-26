From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchdarcs: add SSL_CERT_FILE environment variable
Date: Wed, 26 Apr 2017 21:00:17 +0000
Message-ID: <25251.rc113561338@nixpkgs.nixlore.dev>
In-Reply-To: <25251.patch.aa0383397a9f@nixpkgs.nixlore.dev>
References: <25251@nixpkgs.nixlore.dev> <25251.patch.aa0383397a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25251#discussion_r113561338
X-GitHub-Login: copumpkin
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

Shouldn't this be `NIX_SSL_CERT_FILE` nowadays? @edolstra is there central guidance on how the variable should be used across the repo?
