From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: fix VPN activation through nm-applet
Date: Thu, 26 Jul 2018 13:13:40 +0000
Message-ID: <44037.c408092767@nixpkgs.nixlore.dev>
In-Reply-To: <44037@nixpkgs.nixlore.dev>
References: <44037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44037#issuecomment-408092767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44037&attempt_id=3487148a-b348-4105-a396-1dbfd4375eb6)

Attempted: networkmanager, networkmanagerapplet

Partial log (click to expand)
```
/nix/store/f34w7jqys6c9ha6j5v7q5s2npi0lf4vr-network-manager-1.12.2-dev/include/libnm/nm-device-ovs-bridge.h:45:1: error: macro "G_UNAVAILABLE" passed 3 arguments, but takes just 2
 NM_AVAILABLE_IN_1_12_2
 ^~~~~~~~~~~~~~~~~~~~~~
/nix/store/f34w7jqys6c9ha6j5v7q5s2npi0lf4vr-network-manager-1.12.2-dev/include/libnm/nm-device-ovs-bridge.h:46:1: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'const'
 const GPtrArray *nm_device_ovs_bridge_get_slaves (NMDeviceOvsBridge *device);
 ^~~~~
[111/135] Compiling C object 'src/libnm-gtk/src@libnm-gtk@@nm-gtk@sha/nm-vpn-password-dialog.c.o'.
ninja: build stopped: subcommand failed.
builder for '/nix/store/jg6c9qx74k0swn1r13lswhxgivma8y71-network-manager-applet-1.8.14.drv' failed with exit code 1
error: build of '/nix/store/jg6c9qx74k0swn1r13lswhxgivma8y71-network-manager-applet-1.8.14.drv' failed
```
