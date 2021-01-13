From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: unable to route all traffic through interface
Date: Wed, 13 Jan 2021 11:14:10 +0000
Message-ID: <51258.c759381140@nixpkgs.nixlore.dev>
In-Reply-To: <51258@nixpkgs.nixlore.dev>
References: <51258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51258#issuecomment-759381140
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  networking.firewall.checkReversePath = false;
}
```
is working, but i prefer to keep Reverse Path Filter enabled against IP spoofing attacks

> * running `ip route add <server_endpoint_ip> via <gateway_ip> dev <interface>` after wg interface is brought up

in bash:
```sh
server_ip='....' # wireguard server address
dns_server='....' # DNS server address
wireguard_ifname='wg0'

wg-quick up "$wireguard_ifname"

# workaround for rpfilter
has_manual_gateway=false
echo "connection test: ping '$dns_server'"
timeout 1 ping -c1 "$dns_server" >/dev/null || {
  gateway="$(ip route list default | awk '{ print $3 }')"
  echo "Wireguard server seems blocked by Reverse Path Filter"
  echo "set gateway: ip route add '$server_ip' via '$gateway'"
  sudo ip route add "$server_ip" via "$gateway"
  sleep 0.5 # wait for 'ip route add' to take effect
  has_manual_gateway=true
}

if $has_manual_gateway
then echo "To disconnect from VPN, run: wg-quick down $wireguard_ifname; sudo ip route del $server_ip"
else echo "To disconnect from VPN, run: wg-quick down $wireguard_ifname"
fi
```
