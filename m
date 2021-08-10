From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users:added users.allowLoginless
Date: Tue, 10 Aug 2021 09:42:24 +0000
Message-ID: <73106.rc685861898@nixpkgs.nixlore.dev>
In-Reply-To: <73106.rc685186976@nixpkgs.nixlore.dev>
References: <73106@nixpkgs.nixlore.dev> <73106.rc685186976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73106#discussion_r685861898
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -473,14 +475,15 @@ in {
> [...]
> -    };
>  
> +    users.allowLoginless = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Whether to allow being locked out of your system by not allowing
> +        login to any administrator user.

https://github.com/NixOS/nixpkgs/issues/73003 mentions several use cases:
* Allowing login only via ssh keys
* Hardening a container
