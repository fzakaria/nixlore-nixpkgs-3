From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_=F0=9F=90=89=F0=9F=94=A5=F0=9F=92=80_(draft)_(W?= =?utf-8?q?IP)_wireguard:_allow_whole-internet_VPN_configuration_(do_not_m?= =?utf-8?q?erge)_=F0=9F=92=80=F0=9F=94=A5=F0=9F=90=89?=
Date: Thu, 08 Aug 2019 12:11:35 +0000
Message-ID: <66300.r272526723@nixpkgs.nixlore.dev>
In-Reply-To: <66300@nixpkgs.nixlore.dev>
References: <66300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66300#pullrequestreview-272526723
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Apart from what has already been commented, I don't really have anything to add :slightly_smiling_face: 

For myself I put toghether a 'works-for-me' setup to route everything through my vpn, I only have static default routes through my wireguard tunnel and use a stripped down dhcpcd which isn't allowed to add routes, dns servers or default gateways and instead only replaces the /32 and /128 routes to my wireguard endpoint with `networking.dhcpcd.runHook`.
This is certainly not for everyone, especially when it comes to weird hotel or train networks, so I appreciate the work on more viable built-in solutions like this and what @lheckemann mentioned :+1: .

Reviewed-by: WilliButz <WilliButz@users.noreply.github.com>
