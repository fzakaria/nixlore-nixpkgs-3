From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr3_5: make code generation reproducible
Date: Tue, 15 Dec 2026 18:21:49 +0000
Message-ID: <582738.rc4934546531@nixpkgs.nixlore.dev>
In-Reply-To: <582738.patch.a001b507053c@nixpkgs.nixlore.dev>
References: <582738@nixpkgs.nixlore.dev> <582738.patch.a001b507053c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582738#discussion_r4934546531
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215182149.IOV0iBOwxGND_tArrS4QaDAqz1PPMEJgl5JQ2yzthTU@z>

> diff --git a/pkgs/by-name/an/antlr3_5/package.nix b/pkgs/by-name/an/antlr3_5/package.nix
> @@ -4,16 +4,25 @@
> [...]
> +  jdk8,
>    jre,
> +  runCommand,
> +  temurin-bin-8,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

Would be nice to avoid `rec` completely
