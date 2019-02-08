From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 08 Feb 2019 23:53:59 +0000
Message-ID: <51733.rc255270503@nixpkgs.nixlore.dev>
In-Reply-To: <51733.rc254975595@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.rc254975595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r255270503
X-GitHub-Login: averelld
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

I've changed it, in case it gets other uses in the future. Currently it had no real effect though, since the ldconfig resolving (of a mostly fixed list of nvidia-libs) is patched out and done instead via string construction of libname + loaded host-kernel nvidia module version.
