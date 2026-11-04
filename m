From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr3_5: make code generation reproducible
Date: Wed, 04 Nov 2026 14:09:42 +0000
Message-ID: <582738.rc4468556916@nixpkgs.nixlore.dev>
In-Reply-To: <582738.patch.a001b507053c@nixpkgs.nixlore.dev>
References: <582738@nixpkgs.nixlore.dev> <582738.patch.a001b507053c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582738#discussion_r4468556916
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104140942.nwHA3rpbtuXvtFOSc1MqiD_O3SwBA5Y8wSaSMegr1VM@z>

> diff --git a/pkgs/by-name/an/antlr3_5/package.nix b/pkgs/by-name/an/antlr3_5/package.nix
> @@ -28,9 +35,66 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    mkdir -p java-src classes
> +    (cd java-src; ${jdk}/bin/jar xf ${antlrSources})
> +
> +    substituteInPlace java-src/org/antlr/Tool.java \
> +      --replace-fail \
> +      '        return new StringBuffer().append(sy).append("-").append(sm).append("-").append(sd).append(" ").append(sh).append(":").append(smin).append(":").append(ssec).toString();' \
> +      '        return "1980-01-01 00:00:00";'

Should these be patch files?
