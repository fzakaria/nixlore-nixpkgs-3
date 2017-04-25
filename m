From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix makewrapper unsupported args
Date: Tue, 25 Apr 2017 10:18:15 +0000
Message-ID: <25185.rc113157605@nixpkgs.nixlore.dev>
In-Reply-To: <25185.patch.12354b8eb55f@nixpkgs.nixlore.dev>
References: <25185@nixpkgs.nixlore.dev> <25185.patch.12354b8eb55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25185#discussion_r113157605
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/die.sh b/pkgs/build-support/setup-hooks/die.sh
> @@ -0,0 +1,21 @@
> [...]
> +    local frame=0
> +    while caller $frame; do
> +        ((frame++));
> +    done
> +    printf "\n"
> +
> +    exit 1
> +}

How does it look like in practice when that happens? Nix's bash is quite convoluted and might have some weird stack trace.
