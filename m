From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_=F0=9F=90=89=F0=9F=94=A5=F0=9F=92=80_(draft)_(W?= =?utf-8?q?IP)_wireguard:_allow_whole-internet_VPN_configuration_(do_not_m?= =?utf-8?q?erge)_=F0=9F=92=80=F0=9F=94=A5=F0=9F=90=89?=
Date: Mon, 21 Oct 2019 13:07:57 +0000
Message-ID: <66300.c544506289@nixpkgs.nixlore.dev>
In-Reply-To: <66300@nixpkgs.nixlore.dev>
References: <66300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66300#issuecomment-544506289
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are multiple ways to achieve 0.0.0.0/0 VPNs besides fwmark, e.g. setting a separate route to your endpoint or using network namespaces, why did you decide on this one?

The problem is that separate routes only reliably work for static default gateway configurations. If you use DHCP, the DHCP client has to set the explicit route to your endpoint via the acquired default gateway which is not an option found in most DHCP clients. While dhcpcd can do this if you add a shell script hook that adds and removes the routes, it's not an ideal solution in general. (See @WilliButz's comment)

Using network namespaces adds another layer of complexity because patching of systemd units is needed. @orivej's solution in https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-450634952 is nice to understand what's needed but it is not a general solution because IMHO for this feature the default network namespace should be the one that only routes via the VPN. Also note that our networking module is not aware of multiple network namespaces so the abstractions for network interface configurations cannot be used for interfaces on other netns than the default. This would need a lot of work to get right.
