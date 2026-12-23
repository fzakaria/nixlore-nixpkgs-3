From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/home-assistant: allow specifying multiple entrypoints in custom-lovelace-modules; home-assistant-custom-lovelace-modules.flightradar24: set all 3 entrypoints
Date: Wed, 23 Dec 2026 20:10:25 +0000
Message-ID: <604952.rc5038039326@nixpkgs.nixlore.dev>
In-Reply-To: <604952.patch.ecb81e98fbc2@nixpkgs.nixlore.dev>
References: <604952@nixpkgs.nixlore.dev> <604952.patch.ecb81e98fbc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604952#discussion_r5038039326
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223201025.uVxo4c5zkIOZg6Xw-uMSOmY3bqu57CMynie31447VnA@z>

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -143,10 +143,24 @@ let
> [...]
> +        };
> +      in
> +      lib.concatMap (
> +        card:
> +        map (
> +          entrypoint:
> +          lib.warnIf (card ? entrypoint)
> +            "${card.pname} uses legacy passthru.entrypoint, rename it to passthru.entrypoints"

```suggestion
            "${card.pname} uses legacy passthru.entrypoint, use passthru.entrypoints instead"
```
because it's not a simple rename
