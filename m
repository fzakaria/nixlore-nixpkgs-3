From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Sun, 22 Mar 2020 18:26:37 +0000
Message-ID: <83132.rc396125585@nixpkgs.nixlore.dev>
In-Reply-To: <83132.patch.8af2e26211d8@nixpkgs.nixlore.dev>
References: <83132@nixpkgs.nixlore.dev> <83132.patch.8af2e26211d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83132#discussion_r396125585
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,189 @@
> [...]
> +            };
> +            response-message = mkOption {
> +              type = types.nullOr types.str;
> +              default = null;
> +              description = "specifies the string that will be returned to the hook initiator";
> +            };
> +            response-headers = mkOption {
> +              type = types.nullOr (types.listOf

`attrsOf str` would be nicer. It's more compact and allows overrides.
If multiple headers of the same name are required, this can be added in a backwards compatible way.
