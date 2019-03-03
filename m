From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Sun, 03 Mar 2019 17:17:36 +0000
Message-ID: <45670.rc261877089@nixpkgs.nixlore.dev>
In-Reply-To: <45670.patch.466beb02143f@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev> <45670.patch.466beb02143f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#discussion_r261877089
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

It would be nice if easyCerts could be used in conjunction with an external etcd cluster. Now this silently disables that possibility without telling the user.   We should probably document this behaviour with **big fat letters** somewhere
