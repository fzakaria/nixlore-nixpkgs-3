From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 08 Feb 2019 07:31:16 +0000
Message-ID: <51733.rc254975595@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r254975595
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/config.toml b/pkgs/applications/virtualization/nvidia-docker/config.toml
> @@ -0,0 +1,13 @@
> [...]
> +#swarm-resource = "DOCKER_RESOURCE_GPU"
> +
> +[nvidia-container-cli]
> +#root = "/run/nvidia/driver"
> +#path = "/usr/bin/nvidia-container-cli"
> +environment = []
> +#debug = "/var/log/nvidia-container-runtime-hook.log"
> +ldcache = "/tmp/ld.so.cache"

Is this directory secure? Since it is world-writeable an attacker might put a different file/symlink here. An alternative could be `/run/docker`
