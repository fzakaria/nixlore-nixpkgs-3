From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenVPN not working inside container
Date: Sun, 18 Sep 2016 16:13:53 +0000
Message-ID: <18708.c247856796@nixpkgs.nixlore.dev>
In-Reply-To: <18708@nixpkgs.nixlore.dev>
References: <18708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18708#issuecomment-247856796
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it seems that, when started manually, OpenVPN also works inside a container _without_ private network:

```
# nixos-container run vpn -- ip link show
1: lo: ...
2: enp1s0: ...
# nixos-container run vpn -- openvpn --config /nix/store/jx60gppis2xs7zgvs29afz5x7nbpj7s0-openvpn-config-main
...
Sun Sep 18 15:54:16 2016 us=312424 Initialization Sequence Completed
```
- OpenVPN failing to access a TUN device doesn't seem to have anything to do with CAP_NET_ADMIN
  - Maybe OpenVPN simply isn't able to access `/dev/net/tun` (as the original error already states d'oh).
