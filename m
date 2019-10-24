From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: add hook to check against dependencies in a requirements.txt file
Date: Thu, 24 Oct 2019 14:23:12 +0000
Message-ID: <71908.rc338603512@nixpkgs.nixlore.dev>
In-Reply-To: <71908.patch.a4061aeb7f5e@nixpkgs.nixlore.dev>
References: <71908@nixpkgs.nixlore.dev> <71908.patch.a4061aeb7f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71908#discussion_r338603512
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/requirements-check-hook.sh b/pkgs/development/interpreters/python/hooks/requirements-check-hook.sh
> @@ -0,0 +1,15 @@
> [...]
> +echo "Sourcing requirements-check-hook"
> +
> +requirementsCheckPhase() {
> +    if [ -z "$requirementsCheckFile" ]; then
> +        echo "Error: no $requirementsCheckFile was given."
> +        exit 1
> +
> +    @pythonCheckInterpreter@ @requirementsCheckScript@ $requirementsCheckFile

Hardcoding the interpreter I don't like very much because it makes it harder when testing a Python env. In that case, one would have to set `PYTHONPATH` or `NIX_PYTHONPATH` to include that env.

The only alternative I see is using that env's Python to execute this, but we can't automate that, which means users would have to copy in the `check-requirements.py` script instead.
