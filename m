From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retdec: split up, greatly reduce in size (by default)
Date: Sat, 03 Feb 2018 10:19:48 +0000
Message-ID: <34539.rc165810958@nixpkgs.nixlore.dev>
In-Reply-To: <34539.patch.5a08309e8d0a@nixpkgs.nixlore.dev>
References: <34539@nixpkgs.nixlore.dev> <34539.patch.5a08309e8d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34539#discussion_r165810958
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -90,13 +97,14 @@ in stdenv.mkDerivation rec {
>      find . -wholename "*/deps/openssl/CMakeLists.txt" -print0 | \
>        xargs -0 sed -i -e 's|OPENSSL_URL .*)|OPENSSL_URL ${openssl})|'
> 
> +    cat > cmake/install-share.sh <<EOF
> +      #!/bin/sh

`#!${pkgs.stdenv.shell}` I would say.
