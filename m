From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Tue, 18 Jul 2017 00:01:10 +0000
Message-ID: <26805.rc127855948@nixpkgs.nixlore.dev>
In-Reply-To: <26805.r50479735@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.r50479735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r127855948
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/autoreconf.sh b/pkgs/build-support/setup-hooks/autoreconf.sh
> @@ -1,7 +1,7 @@
>  preConfigurePhases+=" autoreconfPhase"
>  
>  for i in @autoconf@ @automake@ @libtool@ @gettext@; do
> -    findInputs $i nativePkgs propagated-native-build-inputs
> +    findInputs $i -1

Could you describe the use of -1 in a comment? It's not clear when reading this.
