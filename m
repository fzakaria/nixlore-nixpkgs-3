From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breakpointHook: add for debugging failing builds
Date: Fri, 22 Jun 2018 14:23:33 +0000
Message-ID: <42371.rc197461464@nixpkgs.nixlore.dev>
In-Reply-To: <42371.patch.f10b935f84d0@nixpkgs.nixlore.dev>
References: <42371@nixpkgs.nixlore.dev> <42371.patch.f10b935f84d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42371#discussion_r197461464
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/breakpoint-hook.sh b/pkgs/build-support/setup-hooks/breakpoint-hook.sh
> @@ -0,0 +1,9 @@
> [...]
> +    local red='\033[0;31m'
> +    local no_color='\033[0m'
> +
> +    echo -e "${red}build failed in ${curPhase} with exit code ${exitCode}${no_color}"
> +    printf "To attach install cntr into your profile and run the following command as root:\n\n"
> +    sh -c "echo '   cntr attach -t command cntr-${out}'; while true; do sleep 99999999; done"
> +}
> +failureHooks+=(breakpointHook)

Maybe this should also add an exitHook that fails the build to avoid accidental inclusion in a pr?
