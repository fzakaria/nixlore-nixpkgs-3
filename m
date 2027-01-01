From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] linuxPackages.rtl88x2bu: 0-unstable-2026-10-27 -> 0-unstable-2026-12-04
Date: Fri, 01 Jan 2027 22:51:03 +0000
Message-ID: <610337.c8292890278@nixpkgs.nixlore.dev>
In-Reply-To: <610337@nixpkgs.nixlore.dev>
References: <610337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610337#issuecomment-8292890278
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 610337`
Commit: `5ee08c2d8dd48666c42289420e68114724837753`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- linuxPackages_latest.rtl88x2bu (linuxKernel.packages.linux_7_4.rtl88x2bu)

  ✅ 8 packages built:

- linuxKernel.packages.linux_6_6.rtl88x2bu
- linuxKernel.packages.linux_6_1.rtl88x2bu
- linuxPackages.rtl88x2bu (linuxKernel.packages.linux_6_18.rtl88x2bu)
- linuxPackages_xanmod_stable.rtl88x2bu (linuxKernel.packages.linux_xanmod_stable.rtl88x2bu, linuxKernel.packages.linux_xanmod_latest.rtl88x2bu, linuxPackages_xanmod_latest.rtl88x2bu)
- linuxKernel.packages.linux_7_3.rtl88x2bu
- linuxPackages_zen.rtl88x2bu (linuxKernel.packages.linux_zen.rtl88x2bu)
- linuxKernel.packages.linux_6_12.rtl88x2bu
- linuxPackages_xanmod.rtl88x2bu (linuxKernel.packages.linux_xanmod.rtl88x2bu)

---

linuxPackages_latest.rtl88x2bu
<pre>10639 |         .get_key = cfg80211_rtw_get_key,
      |                    ^~~~~~~~~~~~~~~~~~~~
os_dep/linux/ioctl_cfg80211.c:10639:20: note: (near initialization for &#x27;rtw_cfg80211_ops.get_key&#x27;)
os_dep/linux/ioctl_cfg80211.c:2096:12: note: &#x27;cfg80211_rtw_get_key&#x27; declared here
 2096 | static int cfg80211_rtw_get_key(struct wiphy *wiphy,
      |            ^~~~~~~~~~~~~~~~~~~~
os_dep/linux/ioctl_cfg80211.c:10640:20: error: initialization of &#x27;int (*)(struct wiphy *, struct wireless_dev *, int,  u8,  enum nl80211_key_type,  const u8 *)&#x27; {aka &#x27;int (*)(struct wiphy *, struct wireless_dev *, int,  unsigned char,  enum nl80211_key_type,  const unsigned char *)&#x27;} from incompatible pointer type &#x27;int (*)(struct wiphy *, struct wireless_dev *, int,  u8,  bool,  const u8 *)&#x27; {aka &#x27;int (*)(struct wiphy *, struct wireless_dev *, int,  unsigned char,  _Bool,  const unsigned char *)&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types^G-Wincompatible-pointer-types8;;^G]
10640 |         .del_key = cfg80211_rtw_del_key,
      |                    ^~~~~~~~~~~~~~~~~~~~
os_dep/linux/ioctl_cfg80211.c:10640:20: note: (near initialization for &#x27;rtw_cfg80211_ops.del_key&#x27;)
os_dep/linux/ioctl_cfg80211.c:2295:12: note: &#x27;cfg80211_rtw_del_key&#x27; declared here
 2295 | static int cfg80211_rtw_del_key(struct wiphy *wiphy,
      |            ^~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/jdvfrzqwzb4vn1q0l4bnpax4pwiigl5h-linux-7.4-dev/lib/modules/7.4.0/source/scripts/Makefile.build:290: os_dep/linux/ioctl_cfg80211.o] Error 1
make[3]: *** [/nix/store/jdvfrzqwzb4vn1q0l4bnpax4pwiigl5h-linux-7.4-dev/lib/modules/7.4.0/source/Makefile:2247: .] Error 2
make[2]: *** [/nix/store/jdvfrzqwzb4vn1q0l4bnpax4pwiigl5h-linux-7.4-dev/lib/modules/7.4.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/jdvfrzqwzb4vn1q0l4bnpax4pwiigl5h-linux-7.4-dev/lib/modules/7.4.0/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/jdvfrzqwzb4vn1q0l4bnpax4pwiigl5h-linux-7.4-dev/lib/modules/7.4.0/build&#x27;
make: *** [Makefile:2470: modules] Error 2</pre>
