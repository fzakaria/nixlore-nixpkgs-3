From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Split buildPythonPackage into setup hooks
Date: Fri, 26 Jul 2019 07:23:40 +0000
Message-ID: <64997.rc307617418@nixpkgs.nixlore.dev>
In-Reply-To: <64997.rc306174405@nixpkgs.nixlore.dev>
References: <64997@nixpkgs.nixlore.dev> <64997.rc306174405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64997#discussion_r307617418
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -0,0 +1,24 @@
> [...]
> +
> +pytestCheckPhase() {
> +    echo "Executing pytestCheckPhase"
> +    runHook preCheck
> +
> +    args=" -m pytest"
> +    if ! [ -z "$disabledTests" ]; then
> +      args="$args -k disabledTests"

That was https://github.com/NixOS/nixpkgs/pull/53142
I prefer to do as much as possible in Nix, however, that does not always work. In this case, the problem was that the generated value (a string) cannot be overridden.
