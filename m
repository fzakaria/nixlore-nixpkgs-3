From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Tue, 02 May 2017 09:37:48 +0000
Message-ID: <25426.rc114281642@nixpkgs.nixlore.dev>
In-Reply-To: <25426@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#discussion_r114281642
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes-addons/kube-addon-manager.nix b/nixos/modules/services/cluster/kubernetes-addons/kube-addon-manager.nix
> @@ -0,0 +1,54 @@
> [...]
> +            "containers" = [{
> +                "command" = ["/bin/bash"
> +                    "-c"
> +                    "/opt/kube-addons.sh | tee /var/log/kube-addon-manager.log"
> +                ];
> +                "env" = [{
> +                    "name" = "KUBECTL_OPTS";
> +                    "value" = "--server=${cfg.kubeconfig.server}";

port?
