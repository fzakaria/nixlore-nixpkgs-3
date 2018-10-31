From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dockerPreloader: preload docker images
Date: Wed, 31 Oct 2018 11:26:02 +0000
Message-ID: <49379.rc229655415@nixpkgs.nixlore.dev>
In-Reply-To: <49379.rc229637757@nixpkgs.nixlore.dev>
References: <49379@nixpkgs.nixlore.dev> <49379.rc229637757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49379#discussion_r229655415
X-GitHub-Login: nlewo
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

It is compatible. The assertion is true if the storageDriver is `overlay2`.
