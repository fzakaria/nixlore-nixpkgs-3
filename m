From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flannel: update, add nixos module, add tests
Date: Sat, 01 Oct 2016 15:51:56 +0000
Message-ID: <19016.rc81452396@nixpkgs.nixlore.dev>
In-Reply-To: <19016.patch.feb9fc3aff07@nixpkgs.nixlore.dev>
References: <19016@nixpkgs.nixlore.dev> <19016.patch.feb9fc3aff07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19016#discussion_r81452396
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/flannel.nix b/nixos/modules/services/networking/flannel.nix
> @@ -0,0 +1,153 @@
> [...]
> +        ETCDCTL_CERT_FILE = cfg.etcd.certFile;
> +        ETCDCTL_KEY_FILE = cfg.etcd.keyFile;
> +        ETCDCTL_CA_FILE = cfg.etcd.caFile;
> +        ETCDCTL_PEERS = concatStringsSep "," cfg.etcd.endpoints;
> +      };
> +      preStart = ''
> +        echo "setting network configuration"
> +        until ${pkgs.etcdctl.bin}/bin/etcdctl set /coreos.com/network/config '${builtins.toJSON networkConfig}'

@offlinehacker I presume you meant to do this instead?

```
until ${pkgs.etcdctl.bin}/bin/etcdctl set ${prefix}/config '${builtins.toJSON networkConfig}'
```

I haven't played with flannel yet, so I don't entirely know what I'm doing here, but considering that you're not using `prefix` anywhere, I figured that's where you meant to use it :smile:.
