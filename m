From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.genai-prices: 0.0.61 -> 0.0.62; python3Packages.pydantic-{ai-slim,graph}: 1.102.0 -> 1.103.0
Date: Sat, 26 Dec 2026 03:17:27 +0000
Message-ID: <524838.rc5058552760@nixpkgs.nixlore.dev>
In-Reply-To: <524838.patch.4f9d6630536e@nixpkgs.nixlore.dev>
References: <524838@nixpkgs.nixlore.dev> <524838.patch.4f9d6630536e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524838#discussion_r5058552760
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpx2/default.nix b/pkgs/development/python-modules/httpx2/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +  disabledTests = [
> +    # network access
> +    "test_async_proxy_close"
> +    "test_sync_proxy_close"
> +  ];
> +
> +  passthru.tests = {
> +    inherit httpx2;

This was an accident, right?
