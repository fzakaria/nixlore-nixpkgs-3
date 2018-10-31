From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dockerPreloader: preload docker images
Date: Wed, 31 Oct 2018 10:30:09 +0000
Message-ID: <49379.rc229637757@nixpkgs.nixlore.dev>
In-Reply-To: <49379.patch.21bd8c7ff855@nixpkgs.nixlore.dev>
References: <49379@nixpkgs.nixlore.dev> <49379.patch.21bd8c7ff855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49379#discussion_r229637757
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-preloader.nix b/nixos/modules/virtualisation/docker-preloader.nix
> @@ -0,0 +1,135 @@
> [...]
> +  };
> +
> +  config = {
> +    assertions = [{
> +      # If docker.storageDriver is null, Docker choose the storage
> +      # driver. So, in this case, we cannot be sure overlay2 is used.
> +      assertion = cfg.dockerPreloader.images == []
> +        || cfg.docker.storageDriver == "overlay2"

why is "overlay2" not compatible with overlay2?
