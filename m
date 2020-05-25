From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tasks/network-interfaces.nix:_Enable_ip=5Fforwa?= =?utf-8?q?rding_for_ipv4_and_p=E2=80=A6?=
Date: Mon, 25 May 2020 19:04:18 +0000
Message-ID: <62671.r417845532@nixpkgs.nixlore.dev>
In-Reply-To: <62671@nixpkgs.nixlore.dev>
References: <62671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62671#pullrequestreview-417845532
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The description for `networking.interfaces.<name?>.proxyARP` needs to be updated - it still refers to the NDP bits.

Also, please update the commit message to something like this:
```
tasks/networking-interfaces.nix: remove broken NDP bits from proxyARP option

The `networking.interfaces.<name?>.proxyARP` previously mentioned it would also enable IPv6 forwarding and `proxy_ndp`.

However, the `proxy_ndp` option was never actually set (as it did set the non-existing `net.ipv6.conf.proxy_arp` sysctl instead), and `proxy_ndp` also needs individual entries
for each ip to proxy for.

Proxy ARP and Proxy NDP are two different concepts, and enabling the latter
should be a conscious decision.

This commit removes the broken NDP support, and disables explicitly
enabling IPv6 forwarding (which is the default in most cases anyways)

Fixes #62339.
```
