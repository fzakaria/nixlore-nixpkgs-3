From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Split buildPythonPackage into setup hooks
Date: Tue, 23 Jul 2019 08:06:42 +0000
Message-ID: <64997.rc306180860@nixpkgs.nixlore.dev>
In-Reply-To: <64997.rc306174405@nixpkgs.nixlore.dev>
References: <64997@nixpkgs.nixlore.dev> <64997.rc306174405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64997#discussion_r306180860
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

Yes. Note it's not yet correct. Need to implement the "and not <test>" bit. Here I dislike having to write these things in bash.
