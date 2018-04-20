From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] networkmanager: enrich dispatcher PATH
Date: Fri, 20 Apr 2018 08:14:08 +0000
Message-ID: <39142.c383020044@nixpkgs.nixlore.dev>
In-Reply-To: <39142@nixpkgs.nixlore.dev>
References: <39142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39142#issuecomment-383020044
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not necessarely related to my PR but might make me add a fix; it seems like on nixos-unstable, dispatched scripts are not run ?
```
Apr 20 16:48:24 client nm-dispatcher[544]: find-scripts: Cannot execute '/etc/NetworkManager/dispatcher.d/03userscript0001': not executable by owner.
Apr 20 16:48:24 client nm-dispatcher[544]: find-scripts: Cannot execute '/etc/NetworkManager/dispatcher.d/02overridedns': not owned by root.
Apr 20 16:48:24 client nm-dispatcher[544]: find-scripts: Cannot execute '/etc/NetworkManager/dispatcher.d/03userscript0002': not executable by owner.
Apr 20 17:06:57 client systemd[1]: Started Network Manager Script Dispatcher Service.
Apr 20 17:06:57 client nm-dispatcher[909]: find-scripts: Cannot execute '/etc/NetworkManager/dispatcher.d/03userscript0001': not executable by owner.
Apr 20 17:06:57 client nm-dispatcher[909]: find-scripts: Cannot execute '/etc/NetworkManager/dispatcher.d/02overridedns': not owned by root.
Apr 20 17:06:57 client nm-dispatcher[909]: find-scripts: Cannot execute '/etc/NetworkManager/dispatcher.d/03userscript0002': not executable by owner.
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: new request (0 scripts)
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: PATH=/no-such-path
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_DAD_WAIT_TIME=0
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_REQUESTED_TIME_OFFSET=1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_DOMAIN_NAME_SERVERS=192.168.128.1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_BROADCAST_ADDRESS=192.168.128.255
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_IP_ADDRESS=192.168.128.241
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_SUBNET_MASK=255.255.255.0
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_DHCP_LEASE_TIME=3600
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_DHCP_MESSAGE_TYPE=5
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_NEXT_SERVER=192.168.128.1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_DHCP_REBINDING_TIME=3150
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_REQUESTED_WPAD=1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_REQUESTED_SUBNET_MASK=1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_EXPIRY=1524215217
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_DHCP_SERVER_IDENTIFIER=192.168.128.1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_DHCP_RENEWAL_TIME=1800
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_HOST_NAME=client
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_REQUESTED_MS_CLASSLESS_STATIC_ROUTES=1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_NETWORK_NUMBER=192.168.128.0
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_REQUESTED_BROADCAST_ADDRESS=1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_REQUESTED_ROUTERS=1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_REQUESTED_NTP_SERVERS=1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_REQUESTED_RFC3442_CLASSLESS_STATIC_ROUTES=1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_REQUESTED_STATIC_ROUTES=1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_REQUESTED_DOMAIN_NAME=1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_ROUTERS=192.168.128.1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_REQUESTED_HOST_NAME=1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DHCP4_REQUESTED_DOMAIN_NAME_SERVERS=1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: IP6_NUM_ROUTES=2
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: IP6_ROUTE_1=fe80::/64 :: 256
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: IP6_ROUTE_0=ff00::/8 :: 256
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: IP6_GATEWAY=::
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: IP6_NUM_ADDRESSES=1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: IP6_ADDRESS_0=fe80::8e9b:4594:ead1:1648/64 ::
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: IP4_NUM_ROUTES=1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: IP4_ROUTE_0=192.168.128.0/24 0.0.0.0 102
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: IP4_NAMESERVERS=192.168.128.1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: IP4_GATEWAY=192.168.128.1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: IP4_NUM_ADDRESSES=1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: IP4_ADDRESS_0=192.168.128.241/24 192.168.128.1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DEVICE_IP_IFACE=enp0s3
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: DEVICE_IFACE=enp0s3
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: CONNECTION_ID=Wired connection 1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: CONNECTION_UUID=0d27a662-b41f-37f7-a623-2c5c6164d2c0
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: environment: CONNECTION_DBUS_PATH=/org/freedesktop/NetworkManager/Settings/1
Apr 20 17:06:57 client nm-dispatcher[909]: req:1 'up' [enp0s3]: completed: no scripts
Apr 20 17:06:57 client NetworkManager[468]: <debug> [1524211617.5465] dispatcher: (9) succeeded but no scripts invoked



```
while the script is executable and owned by root
```
ls -l /etc/NetworkManager/dispatcher.d/03userscript0001                                                                                                                                                                                                            
lrwxrwxrwx 1 root root 56 Apr 20 16:48 /etc/NetworkManager/dispatcher.d/03userscript0001 -> /etc/static/NetworkManager/dispatcher.d/03userscript0001
```
In networkmanager module, scripts are dispatched via
```
etc.environment = ....
      ++ lib.imap1 (i: s: {
        inherit (s) source;
        target = "NetworkManager/dispatcher.d/${dispatcherTypesSubdirMap.${s.type}}03userscript${lib.fixedWidthNumber 4 i}";
      }) cfg.dispatcherScripts;
```
