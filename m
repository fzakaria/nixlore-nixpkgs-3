From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Interface unreachable after adding IPv6 address
Date: Sat, 09 May 2026 15:50:34 +0000
Message-ID: <25455.c4412916783@nixpkgs.nixlore.dev>
In-Reply-To: <25455@nixpkgs.nixlore.dev>
References: <25455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25455#issuecomment-4412916783
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified 2026-05: substantively fixed in the scripted networking module.

`nixos/modules/tasks/network-interfaces-scripted.nix` now sets `stopIfChanged = false` on `network-addresses-<iface>.service` with an explicit comment: *"Restart rather than stop+start this unit to prevent the network from dying during switch-to-configuration."* The address command is also `ip addr replace ... nodad` (idempotent), so even when the unit does run, addresses are updated atomically rather than deleted+re-added.

The reproducer's NixOS version (17.03) is long EOL, and `networking.useNetworkd = true` (systemd-networkd) is the recommended path now and avoids this code path entirely. Closing as fixed — please reopen with a fresh repro on a current release if you still hit it.
