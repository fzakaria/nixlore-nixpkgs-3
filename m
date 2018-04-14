From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-4 -> 2.9.5-5
Date: Sat, 14 Apr 2018 18:36:32 +0000
Message-ID: <38936.rc181559977@nixpkgs.nixlore.dev>
In-Reply-To: <38936.patch.0bc3b88eed25@nixpkgs.nixlore.dev>
References: <38936@nixpkgs.nixlore.dev> <38936.patch.0bc3b88eed25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38936#discussion_r181559977
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/testssl/default.nix b/pkgs/applications/networking/testssl/default.nix
> @@ -12,22 +11,33 @@ in stdenv.mkDerivation rec {
> [...]
> -  patches = [ ./testssl.patch ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [
> +    coreutils # for pwd and printf
> +    dnsutils  # for dig
> +    nettools  # for hostname
> +    openssl   # for openssl
> +    openssl   # for openssl

The line is there twice
