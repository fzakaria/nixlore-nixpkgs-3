From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd service: order before network target
Date: Mon, 06 Aug 2018 11:08:53 +0000
Message-ID: <44524.c410673195@nixpkgs.nixlore.dev>
In-Reply-To: <44524@nixpkgs.nixlore.dev>
References: <44524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44524#issuecomment-410673195
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 The dhcpcd unit already activates `network-online.target` if a lease has been obtained but unfortunately does this on IPv6 or IPv4. So `network-online.target` may be activated without an IPv4 default route if IPv6 succeeds first.

Dhcpcd can be configured to either wait for IPv4 or IPv6 but this will break IPv4-only or IPv6-only systems. Not sure what we should do here without introducing new options and rethinking the NixOS networking autoconfiguration logic.

For instance, we might move away from automatic DHCP on all interfaces and let `nixos-generate-config` detect the physical networking interfaces and add a small example block to `configuration.nix`. Or adding wildcard matching for interfaces (which is possible with both dhcpcd and networkd) and add a default block for `en*` or similar. In that case you would have to specify whether you have IPv4 or IPv6 connectivity and if you've done that wrong, well, `network-online.target` might wait for a while.

@vincentbernat The preferred solution for now is to add a `wantedBy` for `network-online.target` in the `cloud-init.service`. Is this a problem for you?
