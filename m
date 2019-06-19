From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] setup.sh: add dontConfigure
Date: Wed, 19 Jun 2019 15:28:43 +0000
Message-ID: <63520.rc295362505@nixpkgs.nixlore.dev>
In-Reply-To: <63520.rc295348685@nixpkgs.nixlore.dev>
References: <63520@nixpkgs.nixlore.dev> <63520.rc295348685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63520#discussion_r295362505
X-GitHub-Login: worldofpeace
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

Well we have `doCheck` so there's this interesting use of polarities here.
I'm under the impression that `doCheck` exists to enable because it's default skipped.
Other phases should not be skipped and be explicitly disabled otherwise.

So I'd think `dontUnpack` would be the only other one to complete this.
