From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: fix VPN activation through nm-applet
Date: Mon, 30 Jul 2018 11:43:51 +0000
Message-ID: <44037.c408835546@nixpkgs.nixlore.dev>
In-Reply-To: <44037@nixpkgs.nixlore.dev>
References: <44037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44037#issuecomment-408835546
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can no longer compile the openconnect plugin after applying this pull request:

```
/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I..    -DNETWORKMANAGER_COMPILATION=NM_NETWORKMANAGER_COMPILATION_LIB_BASE -DNM_PLUGIN_DIR=\"/nix/store/rf3k7ynq4m1ml5s7dac3i00g58x20fvw-NetworkManager-openconnect-gnome-1.2.4/lib/NetworkManager\" -I/nix/store/g4zc2bk8wbcas66r9s2jbqba7clmilw2-glib-2.56.0-dev/include/glib-2.0 -I/nix/store/lgl3w7k7rm2qi99r94aarcgippppwsc5-glib-2.56.0/lib/glib-2.0/include -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_32 -I/nix/store/0x8rx6zl1d8pf8vmw455n7498pc00j3i-openconnect-7.08-dev/include -I../shared -DICONDIR=\""/nix/store/rf3k7ynq4m1ml5s7dac3i00g58x20fvw-NetworkManager-openconnect-gnome-1.2.4/share/pixmaps"\" -DUIDIR=\""/nix/store/rf3k7ynq4m1ml5s7dac3i00g58x20fvw-NetworkManager-openconnect-gnome-1.2.4/share/gnome-vpn-properties/openconnect"\" -DLOCALEDIR=\"/nix/store/rf3k7ynq4m1ml5s7dac3i00g58x20fvw-NetworkManager-openconnect-gnome-1.2.4/share/locale\" -I/nix/store/0llilw8nzdjd24ki7w5y7crz6psmvs64-network-manager-1.12.2-dev/include/libnm -I/nix/store/g4zc2bk8wbcas66r9s2jbqba7clmilw2-glib-2.56.0-dev/include/glib-2.0 -I/nix/store/lgl3w7k7rm2qi99r94aarcgippppwsc5-glib-2.56.0/lib/glib-2.0/include -DNM_VERSION_MIN_REQUIRED=NM_VERSION_1_2 -DNM_VERSION_MAX_ALLOWED=NM_VERSION_1_4 -Wall -std=gnu89 -Wshadow -Wmissing-declarations -Wmissing-prototypes -Wdeclaration-after-statement -Wformat-security -Wfloat-equal -Wno-unused-parameter -Wno-sign-compare -Wno-duplicate-decl-specifier -Wstrict-prototypes -Wno-unused-but-set-variable -Wno-format-y2k -Wundef -Wimplicit-function-declaration -Wpointer-arith -Winit-self -Wformat-nonliteral -Wmissing-include-dirs -Wno-pragmas -g -O2 -Warray-bounds -Wunused-value -c -o libnm_vpn_plugin_openconnect_la-nm-vpn-plugin-utils.lo `test -f '../shared/nm-utils/nm-vpn-plugin-utils.c' || echo './'`../shared/nm-utils/nm-vpn-plugin-utils.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I.. -DNETWORKMANAGER_COMPILATION=NM_NETWORKMANAGER_COMPILATION_LIB_BASE -DNM_PLUGIN_DIR=\"/nix/store/rf3k7ynq4m1ml5s7dac3i00g58x20fvw-NetworkManager-openconnect-gnome-1.2.4/lib/NetworkManager\" -I/nix/store/g4zc2bk8wbcas66r9s2jbqba7clmilw2-glib-2.56.0-dev/include/glib-2.0 -I/nix/store/lgl3w7k7rm2qi99r94aarcgippppwsc5-glib-2.56.0/lib/glib-2.0/include -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_32 -I/nix/store/0x8rx6zl1d8pf8vmw455n7498pc00j3i-openconnect-7.08-dev/include -I../shared -DICONDIR=\"/nix/store/rf3k7ynq4m1ml5s7dac3i00g58x20fvw-NetworkManager-openconnect-gnome-1.2.4/share/pixmaps\" -DUIDIR=\"/nix/store/rf3k7ynq4m1ml5s7dac3i00g58x20fvw-NetworkManager-openconnect-gnome-1.2.4/share/gnome-vpn-properties/openconnect\" -DLOCALEDIR=\"/nix/store/rf3k7ynq4m1ml5s7dac3i00g58x20fvw-NetworkManager-openconnect-gnome-1.2.4/share/locale\" -I/nix/store/0llilw8nzdjd24ki7w5y7crz6psmvs64-network-manager-1.12.2-dev/include/libnm -I/nix/store/g4zc2bk8wbcas66r9s2jbqba7clmilw2-glib-2.56.0-dev/include/glib-2.0 -I/nix/store/lgl3w7k7rm2qi99r94aarcgippppwsc5-glib-2.56.0/lib/glib-2.0/include -DNM_VERSION_MIN_REQUIRED=NM_VERSION_1_2 -DNM_VERSION_MAX_ALLOWED=NM_VERSION_1_4 -Wall -std=gnu89 -Wshadow -Wmissing-declarations -Wmissing-prototypes -Wdeclaration-after-statement -Wformat-security -Wfloat-equal -Wno-unused-parameter -Wno-sign-compare -Wno-duplicate-decl-specifier -Wstrict-prototypes -Wno-unused-but-set-variable -Wno-format-y2k -Wundef -Wimplicit-function-declaration -Wpointer-arith -Winit-self -Wformat-nonliteral -Wmissing-include-dirs -Wno-pragmas -g -O2 -Warray-bounds -Wunused-value -c ../shared/nm-utils/nm-vpn-plugin-utils.c  -fPIC -DPIC -o .libs/libnm_vpn_plugin_openconnect_la-nm-vpn-plugin-utils.o
In file included from /nix/store/0llilw8nzdjd24ki7w5y7crz6psmvs64-network-manager-1.12.2-dev/include/libnm/NetworkManager.h:46:0,
                 from ../shared/nm-default.h:89,
                 from ../shared/nm-utils/nm-vpn-plugin-utils.c:22:
/nix/store/0llilw8nzdjd24ki7w5y7crz6psmvs64-network-manager-1.12.2-dev/include/libnm/nm-device-ovs-port.h:45:1: error: macro "G_UNAVAILABLE" passed 3 arguments, but takes just 2
 NM_AVAILABLE_IN_1_12_2
 ^~~~~~~~~~~~~~~~~~~~~~
/nix/store/0llilw8nzdjd24ki7w5y7crz6psmvs64-network-manager-1.12.2-dev/include/libnm/nm-device-ovs-port.h:46:1: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'const'
 const GPtrArray *nm_device_ovs_port_get_slaves (NMDeviceOvsPort *device);
 ^~~~~
In file included from /nix/store/0llilw8nzdjd24ki7w5y7crz6psmvs64-network-manager-1.12.2-dev/include/libnm/NetworkManager.h:47:0,
                 from ../shared/nm-default.h:89,
                 from ../shared/nm-utils/nm-vpn-plugin-utils.c:22:
/nix/store/0llilw8nzdjd24ki7w5y7crz6psmvs64-network-manager-1.12.2-dev/include/libnm/nm-device-ovs-bridge.h:45:1: error: macro "G_UNAVAILABLE" passed 3 arguments, but takes just 2
 NM_AVAILABLE_IN_1_12_2
 ^~~~~~~~~~~~~~~~~~~~~~
/nix/store/0llilw8nzdjd24ki7w5y7crz6psmvs64-network-manager-1.12.2-dev/include/libnm/nm-device-ovs-bridge.h:46:1: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'const'
 const GPtrArray *nm_device_ovs_bridge_get_slaves (NMDeviceOvsBridge *device);
 ^~~~~
make[2]: *** [Makefile:673: libnm_vpn_plugin_openconnect_la-nm-vpn-plugin-utils.lo] Error 1
make[2]: Leaving directory '/build/NetworkManager-openconnect-1.2.4/properties'
make[1]: *** [Makefile:568: all-recursive] Error 1
make[1]: Leaving directory '/build/NetworkManager-openconnect-1.2.4'
make: *** [Makefile:437: all] Error 2
builder for '/nix/store/vhvkya8hf02jdcyy5pycdh1cxlydx9ib-NetworkManager-openconnect-gnome-1.2.4.drv' failed with exit code 2
```
