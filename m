From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breakpointHook: add for debugging failing builds
Date: Fri, 22 Jun 2018 15:24:31 +0000
Message-ID: <42371.rc197481590@nixpkgs.nixlore.dev>
In-Reply-To: <42371.rc197461464@nixpkgs.nixlore.dev>
References: <42371@nixpkgs.nixlore.dev> <42371.rc197461464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42371#discussion_r197481590
X-GitHub-Login: Mic92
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

I would rather not do that because:

```nix
propagatedBuildInputs = [ breakpointHook ];
```

can be quite useful as well.
If this really becomes a problem we can still grep with ofBorg in the git diff.
