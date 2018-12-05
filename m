From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Wed, 05 Dec 2018 18:46:31 +0000
Message-ID: <50293.rc239190034@nixpkgs.nixlore.dev>
In-Reply-To: <50293.rc239185269@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev> <50293.rc239185269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#discussion_r239190034
X-GitHub-Login: matthewbauer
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

I can't remember tbh. ln might have been a better idea but I think I had a package that was already doing this in configurePhase that used cp.
