From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Wed, 05 Dec 2018 18:33:11 +0000
Message-ID: <50293.rc239185269@nixpkgs.nixlore.dev>
In-Reply-To: <50293.patch.92ebfa138330@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev> <50293.patch.92ebfa138330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#discussion_r239185269
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/waf/setup-hook.sh b/pkgs/development/tools/build-managers/waf/setup-hook.sh
> @@ -0,0 +1,62 @@
> +wafConfigurePhase() {
> +    runHook preConfigure
> +
> +    if ! [ -f ./waf ]; then
> +        cp @waf@ waf
> +    fi

Out of curiosity, why did you elect to use `cp` instead of `ln`?
