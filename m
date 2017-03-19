From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] htmldoc: add darwin support
Date: Sun, 19 Mar 2017 12:35:02 +0000
Message-ID: <24050.rc106805459@nixpkgs.nixlore.dev>
In-Reply-To: <24050.patch.fa9400f16f97@nixpkgs.nixlore.dev>
References: <24050@nixpkgs.nixlore.dev> <24050.patch.fa9400f16f97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24050#discussion_r106805459
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/htmldoc/default.nix b/pkgs/tools/typesetting/htmldoc/default.nix
> @@ -6,12 +6,13 @@
> [...]
> +  version = "1.8.29";
> +  name = "htmldoc-${version}";
>    src = fetchurl {
>      url = "https://github.com/michaelrsweet/htmldoc/releases/download"
> -        + "/release-1.8.29/htmldoc-1.8.29-source.tar.gz";
> -    md5 = "14d32bd772e2bc6af7b9b2233724c3ec";
> +      + "/release-${version}/htmldoc-${version}-source.tar.gz";
> +    sha256 = "15x0xdf487j4i4gfap5yr83airxnbp2v4lxaz79a4s3iirrq39p0";

we do not use md5 anymore due known hash collision attacks.
