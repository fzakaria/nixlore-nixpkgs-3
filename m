From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_=F0=9F=90=89=F0=9F=94=A5=F0=9F=92=80_(draft)_(W?= =?utf-8?q?IP)_wireguard:_allow_whole-internet_VPN_configuration_(do_not_m?= =?utf-8?q?erge)_=F0=9F=92=80=F0=9F=94=A5=F0=9F=90=89?=
Date: Mon, 21 Oct 2019 12:48:16 +0000
Message-ID: <66300.r304534219@nixpkgs.nixlore.dev>
In-Reply-To: <66300@nixpkgs.nixlore.dev>
References: <66300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66300#pullrequestreview-304534219
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR and the functionality it implements is not ready and should not be merged in the current state.

  - IPv6 is not implemented (needs the same rules with `ip -6 rule`)
  - As @zx2c4 and @flokli mentioned, policy routing with `ip rule` should not be automatically used if only `fwmark` is set.
  - If policy routing is used either with another new option or by matching default routes in `allowedIPs` (see previous point), please make it possible to configure the `pref` of the rules so that other policy routing rules can still be added and all can work together without issues.
  - Both added policy routing rules IMHO do not make any sense because they unconditionally (either with or without fwmark) route packets via the routing table for traffic inside the VPN. AFAIK `fwmark` is only applied to outgoing packets that are not inside the VPN (Wireguards UDP packets), so the correct rule should be something like `ip rule add fwmark ${values.fwmark} pref 42 table main` for traffic to the wireguard vpn endpoint and all other traffic should go to the wg routing table, like `ip rule add pref 43 table ${values.table}`, shouldn't it? Those rules can, depending on preference, also be negated but the target routing tables need to be exchanged.
