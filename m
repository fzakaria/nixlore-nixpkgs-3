From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Tue, 13 Nov 2018 23:23:50 +0000
Message-ID: <50293.rc233261979@nixpkgs.nixlore.dev>
In-Reply-To: <50293.rc232892347@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev> <50293.rc232892347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#discussion_r233261979
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scons/setup-hook.sh b/pkgs/development/tools/build-managers/scons/setup-hook.sh
> @@ -0,0 +1,90 @@
> [...]
> +            checkTarget=check
> +        elif scons test >/dev/null 2>&1; then
> +            checkTarget=test
> +        fi
> +    fi
> +
> +    if [ -z "${checkTarget:-}" ]; then
> +        echo "no check/test target in ${makefile:-Makefile}, doing nothing"

Thanks, fixed.
