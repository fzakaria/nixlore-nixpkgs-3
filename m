From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr3_5: make code generation reproducible
Date: Sun, 29 Nov 2026 23:33:54 +0000
Message-ID: <582738.rc4733711421@nixpkgs.nixlore.dev>
In-Reply-To: <582738.patch.a001b507053c@nixpkgs.nixlore.dev>
References: <582738@nixpkgs.nixlore.dev> <582738.patch.a001b507053c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582738#discussion_r4733711421
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129233354.8Fw5lGsflgcf_VeepiWdAP3xuInsgIsA5qP9xzN3GJo@z>

> diff --git a/pkgs/by-name/an/antlr3_5/package.nix b/pkgs/by-name/an/antlr3_5/package.nix
> @@ -28,9 +37,46 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    mkdir -p java-src classes
> +    (cd java-src; ${jdk}/bin/jar xf ${antlrSources})
> +
> +    sed -i 's/\r$//' java-src/org/antlr/{Tool.java,tool/{CompositeGrammar,Rule}.java,grammar/v3/DefineGrammarItemsWalker.java}

This is to swap \r\n to \n, right? Having a little comment explaining it would be nice.

Also the nested `{}` expressions are fairly hard to read, it might be worth it to expand it.
