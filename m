From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: fix VPN activation through nm-applet
Date: Thu, 26 Jul 2018 12:51:39 +0000
Message-ID: <44037.c408086647@nixpkgs.nixlore.dev>
In-Reply-To: <44037@nixpkgs.nixlore.dev>
References: <44037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44037#issuecomment-408086647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44037&attempt_id=d02c2bad-5ea6-445d-a7c8-483b1ea94735)

Attempted: networkmanager, networkmanagerapplet

Partial log (click to expand)
```
 NM_AVAILABLE_IN_1_12_2
 ^~~~~~~~~~~~~~~~~~~~~~
/nix/store/0llilw8nzdjd24ki7w5y7crz6psmvs64-network-manager-1.12.2-dev/include/libnm/nm-device-ovs-bridge.h:46:1: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'const'
 const GPtrArray *nm_device_ovs_bridge_get_slaves (NMDeviceOvsBridge *device);
 ^~~~~
[9/135] Compiling C object 'src/utils/src@utils@@utils-libnm-glib@sta/utils.c.o'.
[10/135] Compiling C object 'src/utils/src@utils@@utils-libnm-glib@sta/.._.._shared_nm-utils_nm-shared-utils.c.o'.
ninja: build stopped: subcommand failed.
builder for '/nix/store/12zvi0f7c364pk23b7icplnqj3wq94jl-network-manager-applet-1.8.14.drv' failed with exit code 1
error: build of '/nix/store/12zvi0f7c364pk23b7icplnqj3wq94jl-network-manager-applet-1.8.14.drv' failed
```
