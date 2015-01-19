From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service doesn't start on reboot
Date: Mon, 19 Jan 2015 17:14:34 +0000
Message-ID: <5832.c70528605@nixpkgs.nixlore.dev>
In-Reply-To: <5832@nixpkgs.nixlore.dev>
References: <5832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5832#issuecomment-70528605
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman curently, network.target _does_ wait for (statically configured) interfaces to get assigned an ip address (they use a `Before` on network.target), so I think it is fair to expect the same for dhcp-enabled interfaces as well for consistency.  I agree however that network.target should just signal the starting of the network-stack, not its completion.

If `NetworkManager-online` and `networkd-online` are meant to signal "interface + IP up", then nginx should probably require+after that, right? As that's exactly what nginx needs to wait for, not just "stack started" as it obviously needs a configured (ip assigned) interface to listen on.

However, as NetworkManager and networkd are not enabled by default, it would be nice if this can be abstracted a bit, as dhcpcd _is_ capable of signaling "interface + IP running" and obviously some "networking completed" event/target is needed for many (non-local) services.
