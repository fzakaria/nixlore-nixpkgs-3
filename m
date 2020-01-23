From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Added the option to enable Gitlab Container Registry
Date: Thu, 23 Jan 2020 17:50:49 +0000
Message-ID: <77639.rc370265492@nixpkgs.nixlore.dev>
In-Reply-To: <77639.patch.f2d2951a1bba@nixpkgs.nixlore.dev>
References: <77639@nixpkgs.nixlore.dev> <77639.patch.f2d2951a1bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77639#discussion_r370265492
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -633,6 +669,22 @@ in {
>      # Use postfix to send out mails.
>      services.postfix.enable = mkDefault true;
>  
> +    # Enable Docker Registry, if GitLab-Container Registry is enabled
> +    services.dockerRegistry = {

We don't want any of this to apply unless `services.gitlab.registry.enable` is set to `true`.

```suggestion
    services.dockerRegistry = optionalAttrs cfg.registry.enable {
```
