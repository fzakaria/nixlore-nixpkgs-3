From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Split buildPythonPackage into setup hooks
Date: Tue, 23 Jul 2019 07:52:55 +0000
Message-ID: <64997.rc306174405@nixpkgs.nixlore.dev>
In-Reply-To: <64997.patch.ac8b8d851f3a@nixpkgs.nixlore.dev>
References: <64997@nixpkgs.nixlore.dev> <64997.patch.ac8b8d851f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64997#discussion_r306174405
X-GitHub-Login: Mic92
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

I like this one. We should have the same for nosetest.
