From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iwona (font): init at 0_995
Date: Wed, 01 Nov 2017 18:30:51 +0000
Message-ID: <31067.rc148345116@nixpkgs.nixlore.dev>
In-Reply-To: <31067.patch.1264a3b29ddd@nixpkgs.nixlore.dev>
References: <31067@nixpkgs.nixlore.dev> <31067.patch.1264a3b29ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31067#discussion_r148345116
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iwona/default.nix b/pkgs/data/fonts/iwona/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchzip }:
> +
> +stdenv.mkDerivation rec {
> +  name = "iwona-${version}";
> +  version = "0_995";
> +
> +  src = fetchzip {
> +    url = "jmn.pl/pliki/Iwona-otf-${version}.zip";

Maybe you should explicitly specify `http://` protocol here for clarity ?
