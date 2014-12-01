From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networkd: Blocking issues
Date: Mon, 01 Dec 2014 22:13:17 +0000
Message-ID: <5199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5199
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm leaving this here so other developers are aware of the status of networkd work:
- Resolvconf integration is not ideal as systemd-resolved only triggers flatfile updates of `/run/systemd/resolve/resolv.conf`.
- SIT configuration in systemd is a bit lacking since networkd requires local addresses to be set.
- ~~The MTU and MACAddress cannot be set with the interface name alone.~~ This is handled by our scripts at the moment but it would be nice to see this in networkd.
- Ip addresses managed by networkd are not removed when doing a `nixos-rebuild switch`.
- Resolving myhostname is broken when using networkd.
- Networkd macvlan test is flaky.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5199
