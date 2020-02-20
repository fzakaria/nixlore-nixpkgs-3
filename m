From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: 4.19.16 -> 5.5
Date: Thu, 20 Feb 2020 05:04:13 +0000
Message-ID: <78994.c588611296@nixpkgs.nixlore.dev>
In-Reply-To: <78994@nixpkgs.nixlore.dev>
References: <78994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78994#issuecomment-588611296
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update caused a few failures (not in master yet; based on [this eval diff](https://hydra.nixos.org/eval/1570866?filter=x86_64-linux&compare=1570059&full=), checkboxes for fixes):
- [ ] lockdep — error: unknown type name '__aligned_u64' — maybe it defines `__ASSEMBLY__`?
- [x] dnsmasq — error: 'SIOCGSTAMP' undeclared — probably does not include `linux/sockios.h`
- [x] can-utils — same as dnsmasq
- [x] dpdk — error: 'struct xsk_umem_config' has no member named 'flags' — it assumes that if linux-headers are recent than libbpf is recent; we shall update libbpf
- [ ] iptraf — error: linux/isdn.h: No such file or directory — [isdn.h is gone](https://www.phoronix.com/scan.php?page=news_item&px=Linux-5.3-Removing-Old-ISDN) since Linux 5.3
- [x] klibc — error: 'MAP_PRIVATE' undeclared — probably does not include `linux/mman.h`

(discovered later)
- [x] lkl — [missing defines](https://nix-cache.s3.amazonaws.com/log/9qb97qdx71x7kl2w5ih0xhc1hbss9xf4-lkl-2019-10-04.drv) again; this one is a channel-blocker
