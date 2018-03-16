From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package network-manager is broken
Date: Fri, 16 Mar 2018 01:25:46 +0000
Message-ID: <37153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37153
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The end of the output from my nixos-rebuild on the latest unstable (`unstable-18.09pre132003.13e74a838db`):

```
  CC       src/devices/ovs/src_devices_ovs_libnm_device_plugin_ovs_la-nm-ovsdb.lo
  CC       src/devices/ovs/src_devices_ovs_libnm_device_plugin_ovs_la-nm-ovs-factory.lo
  CC       src/devices/ovs/src_devices_ovs_libnm_device_plugin_ovs_la-nm-device-ovs-interface.lo
In file included from ./shared/nm-default.h:178:0,
                 from src/devices/ovs/nm-device-ovs-interface.c:20:
src/devices/ovs/nm-device-ovs-interface.c: In function 'link_changed':
./shared/nm-utils/nm-macros-internal.h:299:13: error: '_Generic' selector of type 'NMDevice * {aka struct _NMDevice *}' is not compatible with any association
  (_Generic ((obj_expr), \
             ^
./shared/nm-utils/nm-macros-internal.h:352:62: note: in expansion of macro '_NM_CONSTCAST_FULL_2'
 #define _NM_CONSTCAST_FULL_x(type, obj_expr, obj, n, ...)   (_NM_CONSTCAST_FULL_##n (type, obj_expr, obj,                        ##__VA_ARGS__))
                                                              ^~~~~~~~~~~~~~~~~~~
./shared/nm-utils/nm-macros-internal.h:353:62: note: in expansion of macro '_NM_CONSTCAST_FULL_x'
 #define _NM_CONSTCAST_FULL_y(type, obj_expr, obj, n, ...)   (_NM_CONSTCAST_FULL_x   (type, obj_expr, obj, n,                     ##__VA_ARGS__))
                                                              ^~~~~~~~~~~~~~~~~~~~
./shared/nm-utils/nm-macros-internal.h:354:62: note: in expansion of macro '_NM_CONSTCAST_FULL_y'
 #define NM_CONSTCAST_FULL(   type, obj_expr, obj,    ...)   (_NM_CONSTCAST_FULL_y   (type, obj_expr, obj, NM_NARG (dummy, ##__VA_ARGS__), ##__VA_ARGS__))
                                                              ^~~~~~~~~~~~~~~~~~~~
./shared/nm-utils/nm-macros-internal.h:375:3: note: in expansion of macro 'NM_CONSTCAST_FULL'
   NM_CONSTCAST_FULL (type, (obj), _obj, GObject, ##__VA_ARGS__); \
   ^~~~~~~~~~~~~~~~~
./shared/nm-utils/nm-macros-internal.h:679:55: note: in expansion of macro 'NM_GOBJECT_CAST_NON_NULL'
 #define _NM_GET_PRIVATE(self, type, is_check, ...) (&(NM_GOBJECT_CAST_NON_NULL (type, (self), is_check, ##__VA_ARGS__)->_priv))
                                                       ^~~~~~~~~~~~~~~~~~~~~~~~
src/devices/ovs/nm-device-ovs-interface.c:53:51: note: in expansion of macro '_NM_GET_PRIVATE'
 #define NM_DEVICE_OVS_INTERFACE_GET_PRIVATE(self) _NM_GET_PRIVATE (self, NMDeviceOvsInterface, NM_IS_DEVICE_OVS_INTERFACE)
                                                   ^~~~~~~~~~~~~~~
src/devices/ovs/nm-device-ovs-interface.c:119:38: note: in expansion of macro 'NM_DEVICE_OVS_INTERFACE_GET_PRIVATE'
  NMDeviceOvsInterfacePrivate *priv = NM_DEVICE_OVS_INTERFACE_GET_PRIVATE (device);
                                      ^
src/devices/ovs/nm-device-ovs-interface.c: In function 'act_stage3_ip4_config_start':
./shared/nm-utils/nm-macros-internal.h:299:13: error: '_Generic' selector of type 'NMDevice * {aka struct _NMDevice *}' is not compatible with any association
  (_Generic ((obj_expr), \
             ^
./shared/nm-utils/nm-macros-internal.h:352:62: note: in expansion of macro '_NM_CONSTCAST_FULL_2'
 #define _NM_CONSTCAST_FULL_x(type, obj_expr, obj, n, ...)   (_NM_CONSTCAST_FULL_##n (type, obj_expr, obj,                        ##__VA_ARGS__))
                                                              ^~~~~~~~~~~~~~~~~~~
./shared/nm-utils/nm-macros-internal.h:353:62: note: in expansion of macro '_NM_CONSTCAST_FULL_x'
 #define _NM_CONSTCAST_FULL_y(type, obj_expr, obj, n, ...)   (_NM_CONSTCAST_FULL_x   (type, obj_expr, obj, n,                     ##__VA_ARGS__))
                                                              ^~~~~~~~~~~~~~~~~~~~
./shared/nm-utils/nm-macros-internal.h:354:62: note: in expansion of macro '_NM_CONSTCAST_FULL_y'
 #define NM_CONSTCAST_FULL(   type, obj_expr, obj,    ...)   (_NM_CONSTCAST_FULL_y   (type, obj_expr, obj, NM_NARG (dummy, ##__VA_ARGS__), ##__VA_ARGS__))
                                                              ^~~~~~~~~~~~~~~~~~~~
./shared/nm-utils/nm-macros-internal.h:375:3: note: in expansion of macro 'NM_CONSTCAST_FULL'
   NM_CONSTCAST_FULL (type, (obj), _obj, GObject, ##__VA_ARGS__); \
   ^~~~~~~~~~~~~~~~~
./shared/nm-utils/nm-macros-internal.h:679:55: note: in expansion of macro 'NM_GOBJECT_CAST_NON_NULL'
 #define _NM_GET_PRIVATE(self, type, is_check, ...) (&(NM_GOBJECT_CAST_NON_NULL (type, (self), is_check, ##__VA_ARGS__)->_priv))
                                                       ^~~~~~~~~~~~~~~~~~~~~~~~
src/devices/ovs/nm-device-ovs-interface.c:53:51: note: in expansion of macro '_NM_GET_PRIVATE'
 #define NM_DEVICE_OVS_INTERFACE_GET_PRIVATE(self) _NM_GET_PRIVATE (self, NMDeviceOvsInterface, NM_IS_DEVICE_OVS_INTERFACE)
                                                   ^~~~~~~~~~~~~~~
src/devices/ovs/nm-device-ovs-interface.c:144:38: note: in expansion of macro 'NM_DEVICE_OVS_INTERFACE_GET_PRIVATE'
  NMDeviceOvsInterfacePrivate *priv = NM_DEVICE_OVS_INTERFACE_GET_PRIVATE (device);
                                      ^
src/devices/ovs/nm-device-ovs-interface.c: In function 'act_stage3_ip6_config_start':
./shared/nm-utils/nm-macros-internal.h:299:13: error: '_Generic' selector of type 'NMDevice * {aka struct _NMDevice *}' is not compatible with any association
  (_Generic ((obj_expr), \
             ^
./shared/nm-utils/nm-macros-internal.h:352:62: note: in expansion of macro '_NM_CONSTCAST_FULL_2'
 #define _NM_CONSTCAST_FULL_x(type, obj_expr, obj, n, ...)   (_NM_CONSTCAST_FULL_##n (type, obj_expr, obj,                        ##__VA_ARGS__))
                                                              ^~~~~~~~~~~~~~~~~~~
./shared/nm-utils/nm-macros-internal.h:353:62: note: in expansion of macro '_NM_CONSTCAST_FULL_x'
 #define _NM_CONSTCAST_FULL_y(type, obj_expr, obj, n, ...)   (_NM_CONSTCAST_FULL_x   (type, obj_expr, obj, n,                     ##__VA_ARGS__))
                                                              ^~~~~~~~~~~~~~~~~~~~
./shared/nm-utils/nm-macros-internal.h:354:62: note: in expansion of macro '_NM_CONSTCAST_FULL_y'
 #define NM_CONSTCAST_FULL(   type, obj_expr, obj,    ...)   (_NM_CONSTCAST_FULL_y   (type, obj_expr, obj, NM_NARG (dummy, ##__VA_ARGS__), ##__VA_ARGS__))
                                                              ^~~~~~~~~~~~~~~~~~~~
./shared/nm-utils/nm-macros-internal.h:375:3: note: in expansion of macro 'NM_CONSTCAST_FULL'
   NM_CONSTCAST_FULL (type, (obj), _obj, GObject, ##__VA_ARGS__); \
   ^~~~~~~~~~~~~~~~~
./shared/nm-utils/nm-macros-internal.h:679:55: note: in expansion of macro 'NM_GOBJECT_CAST_NON_NULL'
 #define _NM_GET_PRIVATE(self, type, is_check, ...) (&(NM_GOBJECT_CAST_NON_NULL (type, (self), is_check, ##__VA_ARGS__)->_priv))
                                                       ^~~~~~~~~~~~~~~~~~~~~~~~
src/devices/ovs/nm-device-ovs-interface.c:53:51: note: in expansion of macro '_NM_GET_PRIVATE'
 #define NM_DEVICE_OVS_INTERFACE_GET_PRIVATE(self) _NM_GET_PRIVATE (self, NMDeviceOvsInterface, NM_IS_DEVICE_OVS_INTERFACE)
                                                   ^~~~~~~~~~~~~~~
src/devices/ovs/nm-device-ovs-interface.c:162:38: note: in expansion of macro 'NM_DEVICE_OVS_INTERFACE_GET_PRIVATE'
  NMDeviceOvsInterfacePrivate *priv = NM_DEVICE_OVS_INTERFACE_GET_PRIVATE (device);
                                      ^
make[2]: *** [Makefile:12400: src/devices/ovs/src_devices_ovs_libnm_device_plugin_ovs_la-nm-device-ovs-interface.lo] Error 1
make[2]: Leaving directory '/tmp/nix-build-network-manager-1.10.4.drv-0/NetworkManager-1.10.4'
make[1]: *** [Makefile:16339: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-network-manager-1.10.4.drv-0/NetworkManager-1.10.4'
make: *** [Makefile:6746: all] Error 2
builder for ‘/nix/store/w16a2sspzsknag3qpwprh7n8311lf1hg-network-manager-1.10.4.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/m8qmmwfrp3jh5nic5zvm74v4rz64z63i-NetworkManager-fortisslvpn-gnome-1.2.8.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/laxyqb5as7pwg9xgv0dm0g2v8q89l06a-NetworkManager-iodine-gnome-1.2.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/171k20r4fmkhy1sdixpgw7pq8py7fkqs-NetworkManager-l2tp-gnome-1.2.8.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/i8cvbp0340x79jj3gvngv58qby8z2rb2-NetworkManager-openconnect-gnome-1.2.4.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/nfir9dm8wzc8j0al3pif67ra7ivglz1h-NetworkManager-openvpn-gnome-1.8.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/y5safiavmcgrx92rd1apl9bmylkph0ps-NetworkManager-pptp-gnome-1.2.4.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/bk9an7hwqv48nylhhl2gxcvppsj4xgmh-NetworkManager-strongswan-1.4.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ajvfycfqf5s0d6mq5m6rh6wyl4g3nwjw-NetworkManager-vpnc-gnome-1.2.4.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2fszv7y631syh6q70axcfcbk28vy6q3h-dbus-1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/fdmdrny2aa03dpanbvi7knkc0bzb1pq8-hwdb.bin.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/rndjdmf1gkyipxlfi7lywvybb2rzgnwl-libproxy-0.4.15.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6qdbcj4rkva7n84saamlq556b4520pfi-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/vqwn4fp3gancx2mpxxsz0ik0pj71kni3-system-units.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/cvy8z50q4riz18irizrrrnxpy8i62ymp-udev-rules.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/3gfg57b09qgq2kpdnnls9ryyf8ghvcg6-user-units.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/7qa6m19y3skz2z17xhdagv506vavkmlb-nixos-system-renzo-18.09pre132003.13e74a838db.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/7qa6m19y3skz2z17xhdagv506vavkmlb-nixos-system-renzo-18.09pre132003.13e74a838db.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37153
