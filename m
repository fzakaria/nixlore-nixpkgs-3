From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Added the option to enable Gitlab Container Registry
Date: Sun, 09 Feb 2020 23:31:42 +0000
Message-ID: <77639.rc376826801@nixpkgs.nixlore.dev>
In-Reply-To: <77639.patch.f2d2951a1bba@nixpkgs.nixlore.dev>
References: <77639@nixpkgs.nixlore.dev> <77639.patch.f2d2951a1bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77639#discussion_r376826801
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -633,6 +684,19 @@ in {
>      # Use postfix to send out mails.
>      services.postfix.enable = mkDefault true;
>  
> +    # Enable Docker Registry, if GitLab-Container Registry is enabled
> +    services.dockerRegistry = optionalAttrs cfg.registry.enable {
> +      enable = cfg.registry.enable;

this can be true, as the whole attrset is inside a `optionalAttrs cfg.registry.enable`.
