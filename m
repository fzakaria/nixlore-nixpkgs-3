From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Wed, 03 May 2017 00:53:21 +0000
Message-ID: <25426.rc114457930@nixpkgs.nixlore.dev>
In-Reply-To: <25426.patch.2f73f13f9d6b@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev> <25426.patch.2f73f13f9d6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#discussion_r114457930
X-GitHub-Login: copumpkin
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

what's with /opt here?
