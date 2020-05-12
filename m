From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: pre7346_5e7ccdc9 -> pre7534_b92f58f6
Date: Tue, 12 May 2020 13:21:11 +0000
Message-ID: <87663.rc423727046@nixpkgs.nixlore.dev>
In-Reply-To: <87663.patch.15d1011615d1@nixpkgs.nixlore.dev>
References: <87663@nixpkgs.nixlore.dev> <87663.patch.15d1011615d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87663#discussion_r423727046
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -39,7 +41,8 @@ common =
>  
>        nativeBuildInputs =
>          [ pkgconfig ]
> -        ++ lib.optionals is24 [ autoreconfHook autoconf-archive bison flex libxml2 libxslt docbook5 docbook_xsl_ns jq ];
> +        ++ lib.optionals is24 [ autoreconfHook autoconf-archive bison flex libxml2 libxslt
> +                                docbook5 docbook_xsl_ns jq gmock git mercurial ];

Don't add git and mercurial, we already have way too many dependencies.
