From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-setup: use `set -u`
Date: Fri, 11 Aug 2017 21:08:50 +0000
Message-ID: <28057.rc132784111@nixpkgs.nixlore.dev>
In-Reply-To: <28057.patch.81194eef45e2@nixpkgs.nixlore.dev>
References: <28057@nixpkgs.nixlore.dev> <28057.patch.81194eef45e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28057#discussion_r132784111
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -423,7 +460,7 @@ export NIX_BUILD_CORES
>  # Prevent OpenSSL-based applications from using certificates in
>  # /etc/ssl.
>  # Leave it in shells for convenience.
> -if [ -z "$SSL_CERT_FILE" ] && [ -z "$IN_NIX_SHELL" ]; then
> +if [ -z "${SSL_CERT_FILE:-}" ] && [ -z "${IN_NIX_SHELL}" ]; then

Should be `"${IN_NIX_SHELL:-}"`.
