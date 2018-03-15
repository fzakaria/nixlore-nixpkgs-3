From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kubernetes: Patch kube-proxy for iptables 1.6.2 compatibility
Date: Thu, 15 Mar 2018 20:07:12 +0000
Message-ID: <36739.c373506254@nixpkgs.nixlore.dev>
In-Reply-To: <36739@nixpkgs.nixlore.dev>
References: <36739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36739#issuecomment-373506254
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-build nixos/release.nix -A tests.kubernetes.dns.singlenode -A tests.kubernetes.dns.multinode -A tests.kubernetes.rbac.singlenode -A tests.kubernetes.rbac.multinode
/nix/store/jnc32k3xixs12bchmpdwahcsn9hvb4k3-vm-test-run-kubernetes-dns-singlenode
/nix/store/rf5sw70z1g2hxq3zxh5k6jh4z7kagahd-vm-test-run-kubernetes-dns-multinode
/nix/store/yak4mp3j61mn74g89bj9blwkl8pcp2xb-vm-test-run-kubernetes-rbac-singlenode
/nix/store/jypgf9zbwhiwcpcqwlxlcpgd42c7dw35-vm-test-run-kubernetes-rbac-multinode
```

Looks good to me. @Mic92 Should I keep in the changes you made to release.nix or not? It seems they do nothing for ofborg, not sure about Hydra.
