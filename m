From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox 31 freezes when trying to open gmail.com
Date: Sun, 17 Aug 2014 21:16:52 +0000
Message-ID: <3652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3652
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox 31 stops showing gmail.com. It freezes instead. Stderr is full of gstreamer error messages. I never liked GStreamer for it's bloated design! Other sites (including github.com) look fine. Please, fix!

My branch is forked from 0ad11df7cd4364766eb3f37483ab7fd1bc1825bd

Here are the top several messages:

(gst-plugin-scanner:8029): GStreamer-WARNING **: Failed to load plugin '/nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/latin_and_mic.so': /nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/latin_and_mic.so: undefined symbol: check_encoding_conversion_args

(gst-plugin-scanner:8029): GStreamer-WARNING **: Failed to load plugin '/nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/euc_tw_and_big5.so': /nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/euc_tw_and_big5.so: undefined symbol: CurrentMemoryContext

(gst-plugin-scanner:8029): GStreamer-WARNING **: Failed to load plugin '/nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/libmenu.so': /nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/libmenu.so: file too short

(gst-plugin-scanner:8029): GStreamer-WARNING **: Failed to load plugin '/nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/passwordcheck.so': /nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/passwordcheck.so: undefined symbol: check_password_hook

(gst-plugin-scanner:8029): GStreamer-WARNING **: Failed to load plugin '/nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/pppd/2.4.5/radattr.so': /nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/pppd/2.4.5/radattr.so: undefined symbol: ifname

(gst-plugin-scanner:8029): GStreamer-WARNING **: Failed to load plugin '/nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/pppd/2.4.5/passwordfd.so': /nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/pppd/2.4.5/passwordfd.so: undefined symbol: pap_check_hook

(gst-plugin-scanner:8029): GStreamer-WARNING **: Failed to load plugin '/nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/pppd/2.4.5/pppol2tp.so': /nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/pppd/2.4.5/pppol2tp.so: undefined symbol: ifname

(gst-plugin-scanner:8029): GStreamer-WARNING **: Failed to load plugin '/nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/pppd/2.4.5/passprompt.so': /nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/pppd/2.4.5/passprompt.so: undefined symbol: pap_passwd_hook

(gst-plugin-scanner:8029): GStreamer-WARNING **: Failed to load plugin '/nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/pppd/2.4.5/pppoatm.so': /nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/pppd/2.4.5/pppoatm.so: undefined symbol: the_channel

(gst-plugin-scanner:8029): GStreamer-WARNING **: Failed to load plugin '/nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/pppd/2.4.5/radius.so': /nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/pppd/2.4.5/radius.so: undefined symbol: maxoctets

(gst-plugin-scanner:8029): GStreamer-WARNING **: Failed to load plugin '/nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/pppd/2.4.5/openl2tp.so': /nix/store/56ys74zzca4ym4wkk5gad5gzkfxi86sm-system-path/lib/pppd/2.4.5/openl2tp.so: undefined symbol: multilink_join_hook

...

others are similar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3652
