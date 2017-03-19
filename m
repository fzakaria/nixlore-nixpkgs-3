From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] htmldoc: add darwin support
Date: Sun, 19 Mar 2017 15:12:38 +0000
Message-ID: <24050.rc106809061@nixpkgs.nixlore.dev>
In-Reply-To: <24050.patch.fa9400f16f97@nixpkgs.nixlore.dev>
References: <24050@nixpkgs.nixlore.dev> <24050.patch.fa9400f16f97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24050#discussion_r106809061
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/htmldoc/default.nix b/pkgs/tools/typesetting/htmldoc/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  name = "htmldoc-${version}";
> +  src = fetchurl {
> +    url = "https://github.com/michaelrsweet/htmldoc/releases/download"
> +      + "/release-${version}/htmldoc-${version}-source.tar.gz";
> +    sha256 = "15x0xdf487j4i4gfap5yr83airxnbp2v4lxaz79a4s3iirrq39p0";
> +  };
> +  buildInputs =
> +    stdenv.lib.ifEnable stdenv.isDarwin [SystemConfiguration Foundation];

use `stdenv.lib.optionals`, I think ifEnable is deprecated
