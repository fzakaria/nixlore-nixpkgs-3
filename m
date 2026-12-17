From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] imagemagick: enable strictDeps, structuredAttrs, improve cross, use ghostscript_headless
Date: Thu, 17 Dec 2026 21:55:05 +0000
Message-ID: <603207.rc4969751435@nixpkgs.nixlore.dev>
In-Reply-To: <603207.patch.ff81e3c083c2@nixpkgs.nixlore.dev>
References: <603207@nixpkgs.nixlore.dev> <603207.patch.ff81e3c083c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603207#discussion_r4969751435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imagemagick/package.nix b/pkgs/by-name/im/imagemagick/package.nix
> @@ -92,14 +92,32 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "RSVGDecodeDelegate=${lib.getExe librsvg}"
> +  ]
> +  ++ lib.optionals libwebpSupport [
> +    "WebPDecodeDelegate=${lib.getExe' libwebp "dwebp"}"
> +    "WebPEncodeDelegate=${lib.getExe' libwebp "cwebp"}"
> +  ]
> +  ++ lib.optionals ghostscriptSupport [
> +    "PSDelegate=${lib.getExe' ghostscript_headless "gs"}"

Some of the names here are a bit confusing, but I assume this is from upstream?

WWWDecode sounds like Perl, not curl and PS more like photoshop not ghostscript.
