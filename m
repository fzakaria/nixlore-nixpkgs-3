From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: update kombucha to 20261213220021
Date: Tue, 15 Dec 2026 18:07:28 +0000
Message-ID: <602877.rc4934338482@nixpkgs.nixlore.dev>
In-Reply-To: <602877.patch.8c76a59729ee@nixpkgs.nixlore.dev>
References: <602877@nixpkgs.nixlore.dev> <602877.patch.8c76a59729ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602877#discussion_r4934338482
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -138,17 +139,14 @@ buildGoModule (finalAttrs: {
> [...]
> +  # We don't have buildGoDir and $exclude due to the Makefile skipping the default Go build phase
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    GOFLAGS=''${GOFLAGS//-trimpath/} go test ./...
> +
> +    runHook postCheck
> +

nitpick: Remove this trailing whitespace here
