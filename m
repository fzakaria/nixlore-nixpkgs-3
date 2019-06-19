From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] setup.sh: add dontConfigure
Date: Wed, 19 Jun 2019 15:02:49 +0000
Message-ID: <63520.rc295348685@nixpkgs.nixlore.dev>
In-Reply-To: <63520.patch.4a88f4ebfcfb@nixpkgs.nixlore.dev>
References: <63520@nixpkgs.nixlore.dev> <63520.patch.4a88f4ebfcfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63520#discussion_r295348685
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1283,6 +1283,7 @@ genericBuild() {
>      fi
>  
>      for curPhase in $phases; do
> +        if [[ "$curPhase" = configurePhase && -n "${dontConfigure:-}" ]]; then continue; fi
>          if [[ "$curPhase" = buildPhase && -n "${dontBuild:-}" ]]; then continue; fi

Perhaps we should have ```doBuild```, ```dontCheck```, etc. for completeness?
