From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesos broken due to dependency on libnl-3
Date: Fri, 27 Jan 2017 22:33:20 +0000
Message-ID: <22213.c275793215@nixpkgs.nixlore.dev>
In-Reply-To: <22213@nixpkgs.nixlore.dev>
References: <22213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22213#issuecomment-275793215
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this started failing when we updated to `libnl-3.2.29` (/cc @fpletz @grahamc).

In 3.2.28, `nl_has_capability` was defined here: `include/libnl3/netlink/utils.h`
```diff
$ diff -u /nix/store/yj6pgszfh1gzwv18qv5lj475y6c6lnqy-libnl-3.2.28-dev/include/libnl3/netlink/utils.h /nix/store/ljgwlylp1rsxnmvlk4m3k2hj5kn743ih-libnl-3.2.29-dev/include/libnl3/netlink/utils.h
--- /nix/store/yj6pgszfh1gzwv18qv5lj475y6c6lnqy-libnl-3.2.28-dev/include/libnl3/netlink/utils.h 1969-12-31 19:00:01.000000000 -0500
+++ /nix/store/ljgwlylp1rsxnmvlk4m3k2hj5kn743ih-libnl-3.2.29-dev/include/libnl3/netlink/utils.h 1969-12-31 19:00:01.000000000 -0500
@@ -79,156 +79,6 @@
 extern void    nl_dump(struct nl_dump_params *, const char *, ...);
 extern void    nl_dump_line(struct nl_dump_params *, const char *, ...);

-enum {
-       NL_CAPABILITY_NONE,
-
-       /**
-        * rtnl_route_build_msg() no longer guesses the route scope
-        * if explicitly set to RT_SCOPE_NOWHERE.
-        * @ingroup utils
-        */
-       NL_CAPABILITY_ROUTE_BUILD_MSG_SET_SCOPE         = 1,
-#define NL_CAPABILITY_ROUTE_BUILD_MSG_SET_SCOPE NL_CAPABILITY_ROUTE_BUILD_MSG_SET_SCOPE
-
-       /**
-        * rtnl_link_veth_get_peer() now returns a reference that is owned by the
-        * caller and must be released by the caller with rtnl_link_put().
-        */
-       NL_CAPABILITY_ROUTE_LINK_VETH_GET_PEER_OWN_REFERENCE = 2,
-#define NL_CAPABILITY_ROUTE_LINK_VETH_GET_PEER_OWN_REFERENCE NL_CAPABILITY_ROUTE_LINK_VETH_GET_PEER_OWN_REFERENCE
-
-       /**
-        * rtnl_u32_add_action() and rtnl_basic_add_action() now grab a reference to act
-        * caller are free to release its own
-        */
-       NL_CAPABILITY_ROUTE_LINK_CLS_ADD_ACT_OWN_REFERENCE = 3,
-#define NL_CAPABILITY_ROUTE_LINK_CLS_ADD_ACT_OWN_REFERENCE NL_CAPABILITY_ROUTE_LINK_CLS_ADD_ACT_OWN_REFERENCE
-
-       /**
-        * Indicate that the local port is unspecified until the user accesses
-        * it (via nl_socket_get_local_port()) or until nl_connect(). More importantly,
-        * if the port is left unspecified, nl_connect() will retry generating another
-        * port when bind() fails with ADDRINUSE.
-        */
-       NL_CAPABILITY_NL_CONNECT_RETRY_GENERATE_PORT_ON_ADDRINUSE = 4,
-#define NL_CAPABILITY_NL_CONNECT_RETRY_GENERATE_PORT_ON_ADDRINUSE NL_CAPABILITY_NL_CONNECT_RETRY_GENERATE_PORT_ON_ADDRINUSE
-
-       /**
-        * Indicate that rtnl_link_get_kernel() fails with -NLE_OPNOTSUPP in case
-        * of older kernals not supporting lookup by ifname. This changes behavior
-        * from returning -NLE_INVAL to return -NLE_OPNOTSUPP.
-        */
-       NL_CAPABILITY_ROUTE_LINK_GET_KERNEL_FAIL_OPNOTSUPP = 5,
-#define NL_CAPABILITY_ROUTE_LINK_GET_KERNEL_FAIL_OPNOTSUPP NL_CAPABILITY_ROUTE_LINK_GET_KERNEL_FAIL_OPNOTSUPP
-
-       /**
-        * Also consider the a_cacheinfo field (ADDR_ATTR_CACHEINFO) that contains the
-        * address timestamps and expiry when comparing struct rtnl_addr objects with
-        * nl_object_diff().
-        */
-       NL_CAPABILITY_ROUTE_ADDR_COMPARE_CACHEINFO = 6,
-#define NL_CAPABILITY_ROUTE_ADDR_COMPARE_CACHEINFO NL_CAPABILITY_ROUTE_ADDR_COMPARE_CACHEINFO
-
-       /**
-        * The library version is libnl3 3.2.26 or newer. This capability should never be backported.
-        */
-       NL_CAPABILITY_VERSION_3_2_26 = 7,
-#define NL_CAPABILITY_VERSION_3_2_26 NL_CAPABILITY_VERSION_3_2_26
-
-       /**
-        * nl_recv() fails with NLE_MSG_TRUNC if a message got truncated
-        * with NL_MSG_PEEK disabled. Previously, the failed message was wrongly
-        * discarded and the next message received.
-        */
-       NL_CAPABILITY_NL_RECV_FAIL_TRUNC_NO_PEEK = 8,
-#define NL_CAPABILITY_NL_RECV_FAIL_TRUNC_NO_PEEK NL_CAPABILITY_NL_RECV_FAIL_TRUNC_NO_PEEK
-
-       /**
-        * rtnl_link_build_change_request() and rtnl_link_change() would set ifi.ifi_flags but leave
-        * ifi.ifi_change at zero. This was later fixed to set ifi.ifi_change to the flags that are actually
-        * set in changes.
-        */
-       NL_CAPABILITY_LINK_BUILD_CHANGE_REQUEST_SET_CHANGE = 9,
-#define NL_CAPABILITY_LINK_BUILD_CHANGE_REQUEST_SET_CHANGE NL_CAPABILITY_LINK_BUILD_CHANGE_REQUEST_SET_CHANGE
-
-       /**
-        * Between 3.2.14 (64fcb47a36ec12d7e7f00605f6a8952ce985dd08) and 3.2.22 (8571f58f23763d8db7365d02c9b27832ad3d7005),
-        * rtnl_neigh_get() behaved differently and only returned objects with family AF_UNSPEC.
-        * This capability indicates, that the function was fixed. The absense of the capability,
-        * doesn't indicate however which behavior the function will have. So beware. */
-       NL_CAPABILITY_RTNL_NEIGH_GET_FILTER_AF_UNSPEC_FIX = 10,
-#define NL_CAPABILITY_RTNL_NEIGH_GET_FILTER_AF_UNSPEC_FIX NL_CAPABILITY_RTNL_NEIGH_GET_FILTER_AF_UNSPEC_FIX
-
-       /**
-        * The library version is libnl3 3.2.27 or newer. This capability should never be backported.
-        */
-       NL_CAPABILITY_VERSION_3_2_27 = 11,
-#define NL_CAPABILITY_VERSION_3_2_27 NL_CAPABILITY_VERSION_3_2_27
-
-       /**
-        * Properly serialize vlan protocol IFLA_VLAN_PROTOCOL.
-        */
-       NL_CAPABILITY_RTNL_LINK_VLAN_PROTOCOL_SERIALZE = 12,
-#define NL_CAPABILITY_RTNL_LINK_VLAN_PROTOCOL_SERIALZE NL_CAPABILITY_RTNL_LINK_VLAN_PROTOCOL_SERIALZE
-
-       /**
-        * Properly read gre REMOTE port.
-        */
-       NL_CAPABILITY_RTNL_LINK_PARSE_GRE_REMOTE = 13,
-#define NL_CAPABILITY_RTNL_LINK_PARSE_GRE_REMOTE NL_CAPABILITY_RTNL_LINK_PARSE_GRE_REMOTE
-
-       /**
-        * Don't skip over vlan ingress-map entries with "to" field zero when serializing
-        * a netlink message. Previously such entires would be ignored which inhibits the
-        * user from clearing ingress map entries.
-        */
-       NL_CAPABILITY_RTNL_LINK_VLAN_INGRESS_MAP_CLEAR = 14,
-#define NL_CAPABILITY_RTNL_LINK_VLAN_INGRESS_MAP_CLEAR NL_CAPABILITY_RTNL_LINK_VLAN_INGRESS_MAP_CLEAR
-
-       /**
-        * Consider vxlan link info for nl_object_diff().
-        */
-       NL_CAPABILITY_RTNL_LINK_VXLAN_IO_COMPARE = 15,
-#define NL_CAPABILITY_RTNL_LINK_VXLAN_IO_COMPARE NL_CAPABILITY_RTNL_LINK_VXLAN_IO_COMPARE
-
-       /**
-        * Support 64 bit attributes for nl_object_diff().
-        */
-       NL_CAPABILITY_NL_OBJECT_DIFF64 = 16,
-#define NL_CAPABILITY_NL_OBJECT_DIFF64 NL_CAPABILITY_NL_OBJECT_DIFF64
-
-       /**
-        * Support omitting @key argument to xfrmnl_sa_get_*_params() to check
-        * for required buffer size for key.
-        */
-       NL_CAPABILITY_XFRM_SA_KEY_SIZE = 17,
-#define NL_CAPABILITY_XFRM_SA_KEY_SIZE NL_CAPABILITY_XFRM_SA_KEY_SIZE
-
-       /**
-        * Properly handle nl_object_identity() for AF_INET and AF_INET6 addresses
-        * and properly handle the peer/IFA_ADDRESS for IPv4 addresses.
-        */
-       NL_CAPABILITY_RTNL_ADDR_PEER_FIX = 18,
-#define NL_CAPABILITY_RTNL_ADDR_PEER_FIX NL_CAPABILITY_RTNL_ADDR_PEER_FIX
-
-       /**
-        * The library version is libnl3 3.2.28 or newer. This capability should never be backported.
-        */
-       NL_CAPABILITY_VERSION_3_2_28 = 19,
-#define NL_CAPABILITY_VERSION_3_2_28 NL_CAPABILITY_VERSION_3_2_28
-
-       __NL_CAPABILITY_MAX,
-       NL_CAPABILITY_MAX = (__NL_CAPABILITY_MAX - 1),
-#define NL_CAPABILITY_MAX NL_CAPABILITY_MAX
-
-       /**
-        * The range 0x7000 to 0x7FFF is reserved for private capabilities. Upstream libnl3 will
-        * not register capabilities in this range. However, instead of adding private capabilities,
-        * better register their number with upstream libnl3. */
-#define NL_CAPABILITY_IS_USER_RESERVED(cap)    ( ((cap) & ~0x0FFF) == 0x7000 )
-};
-int nl_has_capability (int capability);
-
 #ifdef __cplusplus
 }
 #endif
```
Also (potentially) suspect:
```diff
$ diff -u <(tree /nix/store/yj6pgszfh1gzwv18qv5lj475y6c6lnqy-libnl-3.2.28-dev) <(tree /nix/store/ljgwlylp1rsxnmvlk4m3k2hj5kn743ih-libnl-3.2.29-dev)
--- /proc/self/fd/11    2017-01-27 17:24:03.513478434 -0500
+++ /proc/self/fd/12    2017-01-27 17:24:03.513478434 -0500
@@ -1,4 +1,4 @@
-/nix/store/yj6pgszfh1gzwv18qv5lj475y6c6lnqy-libnl-3.2.28-dev
+/nix/store/ljgwlylp1rsxnmvlk4m3k2hj5kn743ih-libnl-3.2.29-dev
 ├── include
 │   └── libnl3
 │       └── netlink
@@ -55,10 +55,6 @@
 │           ├── object-api.h
 │           ├── object.h
 │           ├── route
-│           │   ├── act
-│           │   │   ├── mirred.h
-│           │   │   └── skbedit.h
-│           │   ├── action.h
 │           │   ├── addr.h
 │           │   ├── class.h
 │           │   ├── classifier.h
@@ -79,21 +75,10 @@
 │           │   │   ├── bonding.h
 │           │   │   ├── bridge.h
 │           │   │   ├── can.h
-│           │   │   ├── inet6.h
 │           │   │   ├── inet.h
 │           │   │   ├── info-api.h
-│           │   │   ├── ip6tnl.h
-│           │   │   ├── ipgre.h
-│           │   │   ├── ipip.h
-│           │   │   ├── ipvlan.h
-│           │   │   ├── ipvti.h
-│           │   │   ├── macsec.h
 │           │   │   ├── macvlan.h
-│           │   │   ├── macvtap.h
-│           │   │   ├── sit.h
-│           │   │   ├── veth.h
 │           │   │   ├── vlan.h
-│           │   │   ├── vrf.h
 │           │   │   └── vxlan.h
 │           │   ├── link.h
 │           │   ├── neighbour.h
@@ -104,8 +89,6 @@
 │           │   │   ├── cbq.h
 │           │   │   ├── dsmark.h
 │           │   │   ├── fifo.h
-│           │   │   ├── fq_codel.h
-│           │   │   ├── hfsc.h
 │           │   │   ├── htb.h
 │           │   │   ├── netem.h
 │           │   │   ├── plug.h
@@ -122,24 +105,15 @@
 │           ├── socket.h
 │           ├── types.h
 │           ├── utils.h
-│           ├── version.h
-│           └── xfrm
-│               ├── ae.h
-│               ├── lifetime.h
-│               ├── sa.h
-│               ├── selector.h
-│               ├── sp.h
-│               └── template.h
+│           └── version.h
 ├── lib
 │   └── pkgconfig
 │       ├── libnl-3.0.pc
 │       ├── libnl-cli-3.0.pc
 │       ├── libnl-genl-3.0.pc
-│       ├── libnl-idiag-3.0.pc
 │       ├── libnl-nf-3.0.pc
-│       ├── libnl-route-3.0.pc
-│       └── libnl-xfrm-3.0.pc
+│       └── libnl-route-3.0.pc
 └── nix-support
     └── propagated-native-build-inputs

-18 directories, 124 files
+16 directories, 100 files
```
