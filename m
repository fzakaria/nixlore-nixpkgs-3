From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Added the option to enable Gitlab Container Registry
Date: Sun, 02 Feb 2020 21:14:16 +0000
Message-ID: <77639.rc373875581@nixpkgs.nixlore.dev>
In-Reply-To: <77639.patch.f2d2951a1bba@nixpkgs.nixlore.dev>
References: <77639@nixpkgs.nixlore.dev> <77639.patch.f2d2951a1bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77639#discussion_r373875581
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -633,6 +669,22 @@ in {
> [...]
> +      enableDelete = true; # This must be true, otherwise GitLab won't manage it correctly
> +      extraConfig = {
> +        REGISTRY_LOG_LEVEL = "info";
> +        REGISTRY_AUTH_TOKEN_REALM = "https://${cfg.host}/jwt/auth";
> +        REGISTRY_AUTH_TOKEN_SERVICE = "container_registry";
> +        REGISTRY_AUTH_TOKEN_ISSUER = "gitlab-issuer";
> +        REGISTRY_AUTH_TOKEN_ROOTCERTBUNDLE = cfg.registry.certFile;
> +        REGISTRY_STORAGE_DELETE_ENABLED = "true";

Again, these should be regular options in the gitlabRegistry module
