From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.10.6 -> 2.11.1
Date: Wed, 23 Dec 2026 16:51:23 +0000
Message-ID: <606534.rc5035722901@nixpkgs.nixlore.dev>
In-Reply-To: <606534.patch.cf9779c3d08e@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev> <606534.patch.cf9779c3d08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534#discussion_r5035722901
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223165123.uGo6Xfr-Y_xLp8WliGX3xjGpIRqwM5bNB6Jt0H7AvUw@z>

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -130,40 +104,62 @@ pythonPackages.buildPythonApplication (finalAttrs: {
> [...]
> +    fi
> +
> +    # Remove the aiolibdatachannel substitution after 2.11.1 as this is no longer pinned to source.
>      substituteInPlace pyproject.toml \
>        --replace-fail "0.0.0" "${finalAttrs.version}" \
> -      --replace-fail "==" ">="
> +      --replace-fail "==" ">=" \
> +      --replace-fail "aiolibdatachannel @ git+https://github.com/music-assistant/aiolibdatachannel@950e7f0fef33000e701bae48e4872913cebbcc9a" "aiolibdatachannel>=${pythonPackages.aiolibdatachannel.version}"

the new aiolibdatachannel package (replacing the custom fork) has the change that is required in the fork. music-assistant `dev` branch now uses the upstream as well, so this replace-fail will go away next release.
