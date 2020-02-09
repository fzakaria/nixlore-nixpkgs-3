From: "thilobillerbeck" <thilobillerbeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Added the option to enable Gitlab Container Registry
Date: Sun, 09 Feb 2020 23:13:08 +0000
Message-ID: <77639.rc376825072@nixpkgs.nixlore.dev>
In-Reply-To: <77639.rc373875587@nixpkgs.nixlore.dev>
References: <77639@nixpkgs.nixlore.dev> <77639.rc373875587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77639#discussion_r376825072
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -633,6 +669,22 @@ in {
> [...]
> +    # Enable Docker Registry, if GitLab-Container Registry is enabled
> +    services.dockerRegistry = optionalAttrs cfg.registry.enable {
> +      enable = cfg.registry.enable;
> +      listenAddress = "127.0.0.1";
> +      port = 5000;
> +      enableDelete = true; # This must be true, otherwise GitLab won't manage it correctly
> +      extraConfig = {
> +        REGISTRY_LOG_LEVEL = "info";

Deletion is not the default. When disabled, GitLab will throw errors, because it cannot fully delete projects.
