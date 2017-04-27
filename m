From: "ahmedtd" <ahmedtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix makewrapper unsupported args
Date: Thu, 27 Apr 2017 06:04:33 +0000
Message-ID: <25185.rc113620840@nixpkgs.nixlore.dev>
In-Reply-To: <25185.rc113157605@nixpkgs.nixlore.dev>
References: <25185@nixpkgs.nixlore.dev> <25185.rc113157605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25185#discussion_r113620840
X-GitHub-Login: ahmedtd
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

It varies in usefulness, depending on how makeWrapper is being called.  Sometimes there's enough information to be helpful, but often the stack trace stops at the point where `stdenv/setup.sh` evaluates the current phase hook.
