From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Added the option to enable Gitlab Container Registry
Date: Thu, 23 Jan 2020 17:37:20 +0000
Message-ID: <77639.rc370259200@nixpkgs.nixlore.dev>
In-Reply-To: <77639.patch.f2d2951a1bba@nixpkgs.nixlore.dev>
References: <77639@nixpkgs.nixlore.dev> <77639.patch.f2d2951a1bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77639#discussion_r370259200
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -381,6 +389,34 @@ in {
> [...]
> +          type = types.bool;
> +          default = false;
> +          description = "Enable GitLab-Container Registry";
> +        };
> +        host = mkOption {
> +          type = types.str;
> +          default = "registry." + config.networking.hostName;
> +          description = "Gitlab-Contaier Registry host name.";

Minor spelling and style nitpicks. Applies to the other descriptions as well.

```suggestion
          description = "GitLab container registry host name.";
```
