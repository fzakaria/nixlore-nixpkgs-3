From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Mon, 04 Mar 2019 10:30:45 +0000
Message-ID: <45670.rc262001344@nixpkgs.nixlore.dev>
In-Reply-To: <45670.rc261877089@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev> <45670.rc261877089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#discussion_r262001344
X-GitHub-Login: johanot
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

@arianvp couldn't you do something like:
```
  services.etcd.enable = pkgs.lib.mkForce false;
  services.kubernetes.apiserver.etcd = {
    servers = [ "some.other.server.org" ];
    keyFile = "/some/key.pem";
    certFile = "/some/cert.pem";
    caFile = "/some/ca.pem";
  };
```
Or am I missing some details here? (The `mkForce` is due to a legacy thing with the flannel module, not easyCerts).

I don't agree with the *silently disables* phrasing. easyCerts is a feature you can opt-in to (or choose not to), which automates almost every part of the setup of a small basic Kubernetes cluster. It was never meant to satisfy every need, nor was it designed to make cluster customizations easy. It doesn't make customization impossible though - just less automatic. :-) I don't know if the current documentation of easyCerts needs a disclaimer of some sort, but feel free to PR both module and docs.
