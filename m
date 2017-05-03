From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Wed, 03 May 2017 13:06:41 +0000
Message-ID: <25426.rc114538555@nixpkgs.nixlore.dev>
In-Reply-To: <25426.rc114457930@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev> <25426.rc114457930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#discussion_r114538555
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kube-addon-manager.nix b/nixos/modules/services/cluster/kubernetes/kube-addon-manager.nix
> @@ -0,0 +1,54 @@
> [...]
> +            "name" = "kube-addon-manager";
> +            "namespace" = "kube-system";
> +        };
> +        "spec" = {
> +            "containers" = [{
> +                "command" = ["/bin/bash"
> +                    "-c"
> +                    "/opt/kube-addons.sh | tee /var/log/kube-addon-manager.log"

this is an addon manager which is a Pod, /opt/kube-addons.sh is from inside the container, its just the way this addon manager is ran.

https://github.com/kubernetes/kubernetes/blob/master/cluster/saltbase/salt/kube-addons/kube-addon-manager.yaml
