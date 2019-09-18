From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Wed, 18 Sep 2019 21:39:42 +0000
Message-ID: <68020.rc325904784@nixpkgs.nixlore.dev>
In-Reply-To: <68020.patch.973d1057d643@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev> <68020.patch.973d1057d643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#discussion_r325904784
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/Makefile b/doc/Makefile
> @@ -1,90 +1,7 @@
> [...]
> -	ln -rfs ./doc-support/result/function-locations.xml functions/library/locations.xml
> -
> -functions/library/generated: doc-support/result
> -	ln -rfs ./doc-support/result/function-docs functions/library/generated
> +all: ${MD_TARGETS}
>  
>  %.section.xml: %.section.md
>  	pandoc $^ -w docbook+smart \

According to the manual pandoc does not support smart extension for docbook.

https://pandoc.org/MANUAL#typography
