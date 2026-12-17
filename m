From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr3_5: make code generation reproducible
Date: Thu, 17 Dec 2026 14:43:11 +0000
Message-ID: <582738.rc4963903492@nixpkgs.nixlore.dev>
In-Reply-To: <582738.rc4963206211@nixpkgs.nixlore.dev>
References: <582738@nixpkgs.nixlore.dev> <582738.rc4963206211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582738#discussion_r4963903492
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Done! I've moved those static test fixtures into separate files in tests/ and verified that the reproducibility test still passes. Also could you take another look? Further feedback is welcome!
