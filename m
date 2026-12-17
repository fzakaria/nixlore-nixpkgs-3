From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] imagemagick: enable strictDeps, structuredAttrs, improve cross, use ghostscript_headless
Date: Thu, 17 Dec 2026 22:02:24 +0000
Message-ID: <603207.rc4969841063@nixpkgs.nixlore.dev>
In-Reply-To: <603207.rc4969751435@nixpkgs.nixlore.dev>
References: <603207@nixpkgs.nixlore.dev> <603207.rc4969751435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603207#discussion_r4969841063
X-GitHub-Login: SFrijters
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

Yeah, they're listed in `configure.ac`, below `# Search for delegates` ; just above that is `# Default delegate definitions` which shows the command names it expects.
