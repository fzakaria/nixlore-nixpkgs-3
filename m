From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix hostapd's place in systemd dependency tree.
Date: Wed, 22 Aug 2018 11:24:35 +0000
Message-ID: <45464.c414999755@nixpkgs.nixlore.dev>
In-Reply-To: <45464@nixpkgs.nixlore.dev>
References: <45464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45464#issuecomment-414999755
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the [dependency graph](https://github.com/NixOS/nixpkgs/files/2310082/zotac.pdf) that I get with this PR. Notice that br0-netdev.service depends on network-link-wlp4s0.service which depends on hostapd.service which depends on sys-subsystem-net-devices-wlp4s0.device.

You can generate this graph yourself with:
```
systemd-analyze dot br0-netdev.service hostapd.service network.target | dot -Tpdf -o /tmp/foo.pdf
```
