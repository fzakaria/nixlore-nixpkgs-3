From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add ipvlan option
Date: Wed, 21 Apr 2021 04:33:15 +0000
Message-ID: <48753.c823768685@nixpkgs.nixlore.dev>
In-Reply-To: <48753@nixpkgs.nixlore.dev>
References: <48753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48753#issuecomment-823768685
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using ipvlans a lot due to "bridging" from wifi currently, and I discovered this issue through the xlink to https://github.com/containernetworking/cni/issues/17 by accident. It would be nice to get better upstream ipvlan support. Currently I just have a small patch copying the nixos-containers macvlan option to provide the ipvlan argument to nspawn containers.

@dcbw Thanks for your explanation in the other thread, it helped me find an issue with a linux ipvlan setup.

This section is wrong because NixOS actually uses DHCPCD
--
-  [ ] TODO:I couldn't get the patch to apply.

The ISC DHCP client (dhclient, which seems to be the default dhcp client on most linuxes) has semi-hardcoded constants for whether the broadcast fag is set in dhcp packets (which seems like an odd thing to do...). A user at https://archive.vn/?url=https://forum.netgate.com/topic/141362/dhcp-client-unable-to-get-lease-from-cable-provider-solved explains as much.  As can be seen at https://github.com/isc-projects/dhcp/search?q=can_receive_unicast_unconfigured , these values are still hardcoded.

It seems the easiest way to tell which API `dhclient` is using is to look at it's `-v` output; you will see something like the following:
```
Listening on LPF/<interface>/<mac address>
Sending on   LPF/<interface>/<mac address>
Sending on   Socket/fallback
```
~~So apparently on NixOS (and most other linuxes), LPF is the default API (or something? It's not entirely obvious from the source https://github.com/isc-projects/dhcp/blob/31e68e5e3b863a4859562e0bb808888d74af7497/includes/osdep.h ).~~ As we can see in the log, packets are sent over  LPF and/or Socket (I'm not sure what's going on here, but seemingly only one packet leaves the interface?). In this case we can see the value is truly hardcoded: https://github.com/isc-projects/dhcp/blob/31e68e5e3b863a4859562e0bb808888d74af7497/common/lpf.c#L497 .

The following demonstrates a patch that makes this work: (be careful about tabs in the patch)
```nix
        nixpkgs.overlays = [ (self: super: {
          dhcp = super.dhcp.overrideAttrs (old: {
            patches = [ (pkgs.writeText "broadcast.patch" ''
              --- a/common/lpf.c
              +++ b/common/lpf.c
              @@ -494,5 +494,5 @@ int can_unicast_without_arp (ip)
               int can_receive_unicast_unconfigured (ip)
                      struct interface_info *ip;
               {
              -       return 1;
              +       return 0;
               }
              --- a/common/socket.c
              +++ b/common/socket.c
              @@ -1196,7 +1196,7 @@ int can_receive_unicast_unconfigured (ip)
                      struct interface_info *ip;
               {
               #if defined (SOCKET_CAN_RECEIVE_UNICAST_UNCONFIGURED)
              -       return 1;
              +       return 0;
               #else
                      return 0;
               #endif
              '') ];
            });          
          }) ];

```
dhcpcd / This section is correct
--
The following is sufficient when `dhcpcd` is used (if you look at the `dhcpcd` man page you will also see flags `-J` and for `clientid`);
```nix
{
#...
        networking.interfaces."iv-${netdev}".useDHCP = true;

        networking.dhcpcd.extraConfig = ''
          broadcast
          clientid ${my_id}
          '';
}
```
