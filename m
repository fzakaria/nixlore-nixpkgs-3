From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.10.6 -> 2.11.1
Date: Wed, 23 Dec 2026 16:54:58 +0000
Message-ID: <606534.rc5035766406@nixpkgs.nixlore.dev>
In-Reply-To: <606534.patch.f78a3a7f437f@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev> <606534.patch.f78a3a7f437f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534#discussion_r5035766406
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radios/0.nix b/pkgs/development/python-modules/radios/0.nix
> @@ -0,0 +1,77 @@
> [...]
> +  __darwinAllowLocalNetworking = true;
> +
> +  meta = {
> +    changelog = "https://github.com/frenck/python-radios/releases/tag/v${finalAttrs.version}";
> +    description = "Asynchronous Python client for the Radio Browser API";
> +    homepage = "https://github.com/frenck/python-radios";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ dotlambda ];

you were already the maintainer for radios/package.nix, so I kept the ownership, this was originally an override in the music-assistant package so same ownership but no longer uses the discouraged overrides.
