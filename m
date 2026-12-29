From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 29 Dec 2026 01:05:46 +0000
Message-ID: <531657.c8169974818@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#issuecomment-8169974818
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One potential problem I noticed when moving all packages to `fetchPnpmCache` is that in certain cases disk usage is higher, and two packages have moved over the 4GB limit allowed by hydra:

```
2351607848 /nix/store/4qpajicci3zrv5113q8m2023cp8rpydy-modrinth-app-unwrapped-pnpm-cache
2370151616 /nix/store/hs3fzjhqki5jmfwqh1azpk5046p2404a-deadlock-mod-manager-pnpm-cache
2463295400 /nix/store/l51w0cwkhbklwhb5dykkchcprb2kl8a1-papra-pnpm-cache
3127006232 /nix/store/9h7gj810lv0cfzx9h7wc5kx0qwkk7q0i-folo-pnpm-cache
3801429168 /nix/store/5pmrnabz3lsbacivx6fl73m50qcwg0aq-t3code-unwrapped-pnpm-cache
3839779632 /nix/store/l5584krnwpzixmmrrbl1rba4wapm5sj6-cherry-studio-pnpm-cache
4067196640 /nix/store/hscq2p3vd18k0af9gsv4ppn9hfr5x9dk-deepseek-harness-pnpm-cache
4113138712 /nix/store/w8smi41a0iii3w4icpkcrn1x8si38rph-openclaw-pnpm-cache
```

`deepseek-harness` was using ~3.7GB before, so it's not a huge increase, it just goes over the limit sadly.

Not sure there's anything we can do, afaict we're already storing compressed tarballs
