From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbitcoin-protocol: init at 3.4.0
Date: Wed, 20 Dec 2017 18:09:22 +0000
Message-ID: <32906.rc158095913@nixpkgs.nixlore.dev>
In-Reply-To: <32906.patch.27b8502601ce@nixpkgs.nixlore.dev>
References: <32906@nixpkgs.nixlore.dev> <32906.patch.27b8502601ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32906#discussion_r158095913
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/libbitcoin/libbitcoin-protocol.nix b/pkgs/tools/misc/libbitcoin/libbitcoin-protocol.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "libbitcoin-protocol";
> +  version = "3.4.0";
> +
> +in stdenv.mkDerivation {
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/libbitcoin/${pname}/archive/v${version}.tar.gz";

Please don't use fetchurl with GitHub archives: https://github.com/NixOS/nix/issues/1735#issuecomment-352082326
