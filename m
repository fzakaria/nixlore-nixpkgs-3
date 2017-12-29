From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stunnel: add module
Date: Fri, 29 Dec 2017 01:09:15 +0000
Message-ID: <33151.rc159016190@nixpkgs.nixlore.dev>
In-Reply-To: <33151.patch.0497d296cf5e@nixpkgs.nixlore.dev>
References: <33151@nixpkgs.nixlore.dev> <33151.patch.0497d296cf5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33151#discussion_r159016190
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
> @@ -0,0 +1,213 @@
> [...]
> +      verifyChain = mkOption {
> +        type = types.bool;
> +        default = true;
> +        description = "Check if the provided certificate is valid (against CAPath)";
> +      };
> +
> +      CAPath = mkOption {
> +        type = types.string;

types.path
