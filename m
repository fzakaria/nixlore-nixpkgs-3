From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mindustry: init at 99 (and updates)
Date: Wed, 06 Nov 2019 14:18:45 +0000
Message-ID: <72306.rc343118503@nixpkgs.nixlore.dev>
In-Reply-To: <72306.rc342302788@nixpkgs.nixlore.dev>
References: <72306@nixpkgs.nixlore.dev> <72306.rc342302788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72306#discussion_r343118503
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    installPhase = ''
> +      find $GRADLE_USER_HOME/caches/modules-2 -type f -regex '.*\.\(jar\|pom\)' \
> +        | perl -pe 's#(.*/([^/]+)/([^/]+)/([^/]+)/[0-9a-f]{30,40}/([^/\s]+))$# ($x = $2) =~ tr|\.|/|; "install -Dm444 $1 \$out/$x/$3/$4/$5" #e' \
> +        | sh
> +    '';
> +    outputHashAlgo = "sha256";
> +    outputHashMode = "recursive";
> +    outputHash = "1s9rxvc4hx2b9nr9kkay4163rl5fmw80diwj8dkybxxqd1axvdpg";

Pinned packr (robovm gets removed).
