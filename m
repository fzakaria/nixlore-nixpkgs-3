From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-crypt: include man pages in output
Date: Tue, 16 Jul 2019 19:22:42 +0000
Message-ID: <64936.rc304079541@nixpkgs.nixlore.dev>
In-Reply-To: <64936.patch.1e9373cb594c@nixpkgs.nixlore.dev>
References: <64936@nixpkgs.nixlore.dev> <64936.patch.1e9373cb594c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64936#discussion_r304079541
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix b/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix
> @@ -12,16 +12,25 @@ stdenv.mkDerivation rec {
>      inherit name;
>    };
>  
> +  nativeBuildInputs = [ libxslt ];

I think we're missing docbook deps
* https://github.com/AGWA/git-crypt/blob/master/man/git-crypt.xml#L1

Build fails like
```
xsltproc --param man.output.in.separate.dir 1 --stringparam man.output.base.dir man/ --param man.output.subdirs.enabled 1 --param man.authors.section.enabled 1 http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl man/git-crypt.xml
error : Resource temporarily unavailable
warning: failed to load external entity "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl"
cannot parse http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl
```

For me with sandboxing
