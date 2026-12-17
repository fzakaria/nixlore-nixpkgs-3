From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr3_5: make code generation reproducible
Date: Thu, 17 Dec 2026 14:18:55 +0000
Message-ID: <582738.rc4963556776@nixpkgs.nixlore.dev>
In-Reply-To: <582738.rc4963206211@nixpkgs.nixlore.dev>
References: <582738@nixpkgs.nixlore.dev> <582738.rc4963206211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582738#discussion_r4963556776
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

Yes, they are entirely static! My original intention was to try to keep those tests self-contained, since these are small + purpose-built test fixtures and keeping them alongside the assertions makes it easier for me to read the code and know what is being tested. That said, I don't have a strong preference so I'm happy to move them to separate files if it brings benefits for maintainability.
