From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support network-namespace based wireguard vpn setup [feature request]
Date: Mon, 17 Dec 2018 00:36:46 +0000
Message-ID: <52411.c447691372@nixpkgs.nixlore.dev>
In-Reply-To: <52411@nixpkgs.nixlore.dev>
References: <52411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-447691372
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, to brainstorm what this might consist of

(1) a new systemd service `wg0-namespace`, which 
(a) creates a network namespace named `physical`
(b) moves `eth0` and `wlan0` (or equivalent) into that namespace
(c) creates the wireguard interface `wg0` inside namespace `physical`
(d) moves `wg0` to the `init` namespace
`phys-net-ns` would conflict with `wpa_supplicant` and `dhcpcd`as they would no longer have access to `eth0`/`wlan0`.

(2) two new systemd services, `wg0-supplicant` and `wg0-dhcpcd`, which are equivalent to the `wpa_supplicant` and `dhcpcd` services, respectively, except that they wrap ExecStart with `ip netns exec physical ...`
these two services depend on `wg0-namespace`

(3) a new systemd service, `wg0-vpn`, which (all in the init namespace)
(a) configures the wg0 interface with private key, peer IP and so on
(b) brings up the interface
(c) adds the interface as default route

(4) optionally a cli utility with the `physexec` functionality described in the wireguard docs, to allow explicitly launching process to bypass the vpn

--

possibly (3) should just be folded into (1).

ideally shutting off the vpn would automatically restore `wpa_supplicant` and `dhcpcd` services (in the default root namespace). I'm not sure if this can be expressed explicitly with systemd units - we might just need an explicit `systemctl` invocation in ExecStopPost
