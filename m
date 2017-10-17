From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] docbook: put DTDs in $out/share/xml instead of $out/xml
Date: Tue, 17 Oct 2017 14:10:18 +0000
Message-ID: <30428.rc145142059@nixpkgs.nixlore.dev>
In-Reply-To: <30428.rc145118326@nixpkgs.nixlore.dev>
References: <30428@nixpkgs.nixlore.dev> <30428.rc145118326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30428#discussion_r145142059
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/builder.sh b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/builder.sh
> @@ -1,7 +1,8 @@
>  source $stdenv/setup
>  
> -mkdir -p $out/xml/dtd/docbook
> -cd $out/xml/dtd/docbook
> +dir=$out/share/${stdenv.lib.replaceStrings [ "-xml" ] [ "" ] name}/dtd

I know - I was trying out some things but had to leave the computer I was working on, hence a commit named "fef". I don't like using ```builder.sh``` either - it's much easier to grok as part of the derivation directly.
