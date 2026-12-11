From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wang-fonts: init at 1.3.0
Date: Fri, 11 Dec 2026 21:19:55 +0000
Message-ID: <600243.rc4894062116@nixpkgs.nixlore.dev>
In-Reply-To: <600243.patch.eeec4cba08be@nixpkgs.nixlore.dev>
References: <600243@nixpkgs.nixlore.dev> <600243.patch.eeec4cba08be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600243#discussion_r4894062116
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211211955.4MB6JNNiGxLarakzoXAUGHtZ2_P5OHp7EVumu0z1_qE@z>

> diff --git a/pkgs/by-name/wa/wang-fonts/package.nix b/pkgs/by-name/wa/wang-fonts/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  installFonts,
> +}:
> +stdenvNoCC.mkDerivation rec {

Lets use `finalAttrs` nixpkgs pattern instead of `rec` to avoid its drawbacks!
- #315337


```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
