From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Mon, 04 Mar 2019 11:01:42 +0000
Message-ID: <45670.rc262012443@nixpkgs.nixlore.dev>
In-Reply-To: <45670.rc261877089@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev> <45670.rc261877089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#discussion_r262012443
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
> @@ -0,0 +1,388 @@
> [...]
> +          echo "Restarting flannel..." >&1
> +          systemctl restart flannel
> +        ''}
> +
> +        echo "Node joined succesfully"
> +      '')];
> +
> +      # isolate etcd on loopback at the master node

Thanks! Makes sense.
