From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Split buildPythonPackage into setup hooks
Date: Fri, 26 Jul 2019 04:41:12 +0000
Message-ID: <64997.rc307586131@nixpkgs.nixlore.dev>
In-Reply-To: <64997.rc306174405@nixpkgs.nixlore.dev>
References: <64997@nixpkgs.nixlore.dev> <64997.rc306174405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64997#discussion_r307586131
X-GitHub-Login: worldofpeace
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

Wasn't there a similar implementation but in nix for this?
Something like having an attribute `disabledTests` but as an argument to `buildPython*`.
