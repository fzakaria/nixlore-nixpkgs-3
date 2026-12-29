From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: preserve string types in YAML manifests
Date: Tue, 29 Dec 2026 16:22:29 +0000
Message-ID: <608946.rc5088221760@nixpkgs.nixlore.dev>
In-Reply-To: <608946.patch.70ca8bf7351c@nixpkgs.nixlore.dev>
References: <608946@nixpkgs.nixlore.dev> <608946.patch.70ca8bf7351c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608946#discussion_r5088221760
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229162229.vmCQhHYG6U5-4vVYTRf7zzP0u20c35LLK81pQx4u9Sk@z>

> diff --git a/nixos/tests/rancher/auto-deploy.nix b/nixos/tests/rancher/auto-deploy.nix
> @@ -199,6 +212,15 @@ in
> [...]
> +                apiVersion = "v1";
> +                kind = "ConfigMap";
> +                metadata = {
> +                  name = "extra-types";
> +                  namespace = "test";
> +                };
> +                data = manifestData;
> +              }

isn't this a code duplication with `manifest.content` in lines 158 - 164?
