From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytest: introduce runTests function
Date: Wed, 02 Jan 2019 12:05:40 +0000
Message-ID: <53142.rc244720450@nixpkgs.nixlore.dev>
In-Reply-To: <53142.patch.1ef164420345@nixpkgs.nixlore.dev>
References: <53142@nixpkgs.nixlore.dev> <53142.patch.1ef164420345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53142#discussion_r244720450
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest/default.nix b/pkgs/development/python-modules/pytest/default.nix
> @@ -3,8 +3,35 @@
> [...]
> +
> +  # runTests is a function that returns a string that can be used as a checkPhase.
> +  runTests = with stdenv.lib; {
> +    disabledTests ? [],     # Disable tests that match expression.
> +    disabledTestIds ? [],   # Disable tests that match given node id's. This is useful in case a test in a specific file needs to be disabled.
> +    options ? [],           # py.test options.
> +    targets ? [],           # py.test files or folders.
> +    variables ? {},         # Environment variables to export.

`variables` is a bit ambiguities. How about `environment` or `environmentVariables`?
