From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr3_5: make code generation reproducible
Date: Thu, 17 Dec 2026 13:53:35 +0000
Message-ID: <582738.rc4963206211@nixpkgs.nixlore.dev>
In-Reply-To: <582738.patch.a001b507053c@nixpkgs.nixlore.dev>
References: <582738@nixpkgs.nixlore.dev> <582738.patch.a001b507053c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582738#discussion_r4963206211
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217135335.b4wET-vWGkcBGjvXKDJ-MlnEr_16ptU8xgQpeQZwF7U@z>

> diff --git a/pkgs/by-name/an/antlr3_5/package.nix b/pkgs/by-name/an/antlr3_5/package.nix
> @@ -28,18 +37,132 @@ stdenv.mkDerivation rec {
> [...]
> +            'import org.antlr.runtime.*;' \
> +            'class Smoke {' \
> +            '  public static void main(String[] args) throws Exception {' \
> +            '    RewriteParser parser = new RewriteParser(new CommonTokenStream(new RewriteLexer(new ANTLRStringStream("abc123"))));' \
> +            '    if (!"(123 abc)".equals(((org.antlr.runtime.tree.Tree) parser.a().getTree()).toStringTree())) throw new AssertionError();' \
> +            '    if (parser.getNumberOfSyntaxErrors() != 0) throw new AssertionError();' \
> +            '  }' \
> +            '}' > Smoke.java

Why not check in Smoke.java and the other files?
Idk what the best practice is here, but this is a completely static file right?
