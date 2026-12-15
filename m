From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vinegar: update kombucha to 20261213220021
Date: Tue, 15 Dec 2026 18:10:54 +0000
Message-ID: <602877.rc4934393991@nixpkgs.nixlore.dev>
In-Reply-To: <602877.patch.431ceeaa0225@nixpkgs.nixlore.dev>
References: <602877@nixpkgs.nixlore.dev> <602877.patch.431ceeaa0225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602877#discussion_r4934393991
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215181054.j2cMlDDJCRcAg1v6dTZBVpzBMdg6y8u6W-7-Q2WfSdU@z>

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -138,17 +139,14 @@ buildGoModule (finalAttrs: {
> [...]
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    GOFLAGS=''${GOFLAGS//-trimpath/} go test ./...
> +
> +    runHook postCheck
> +
>    '';

This should be part of another commit, make sure to add the original author as the author of the commit
