From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Tue, 13 Nov 2018 04:16:30 +0000
Message-ID: <50293.rc232892804@nixpkgs.nixlore.dev>
In-Reply-To: <50293.patch.1ba9fd335d90@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev> <50293.patch.1ba9fd335d90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#discussion_r232892804
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scons/setup-hook.sh b/pkgs/development/tools/build-managers/scons/setup-hook.sh
> @@ -0,0 +1,90 @@
> [...]
> +sconsCheckPhase() {
> +    runHook preCheck
> +
> +    if [ -z "${checkTarget:-}" ]; then
> +        if scons check >/dev/null 2>&1; then
> +            checkTarget=check
> +        elif scons test >/dev/null 2>&1; then
> +            checkTarget=test

Does this run tests, and assume that they don't exist if they fail?
