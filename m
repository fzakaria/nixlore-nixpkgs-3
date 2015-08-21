From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Nightly 40.0.2 segmentation errors
Date: Fri, 21 Aug 2015 13:18:15 +0000
Message-ID: <9368.c133423485@nixpkgs.nixlore.dev>
In-Reply-To: <9368@nixpkgs.nixlore.dev>
References: <9368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9368#issuecomment-133423485
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happend again, newest log:
```
markus@y510p> firefox                                                                                                                                                                                                                                                                                                       ~

(process:2384): GLib-CRITICAL **: g_slice_set_config: assertion 'sys_page_size == 0' failed

(firefox:2384): Gdk-CRITICAL **: IA__gdk_window_get_events: assertion 'GDK_IS_WINDOW (window)' failed

(firefox:2384): GLib-GObject-CRITICAL **: g_object_ref: assertion 'G_IS_OBJECT (object)' failed

(firefox:2384): GLib-GObject-CRITICAL **: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
2015-08-20 20:25:37: stackwalker.cc:125: INFO: Couldn't load symbols for: /nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/libc.so.6|9B8F7DAFC3F3D574BAC02C60596539E60
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: stackwalker.cc:125: INFO: Couldn't load symbols for: /nix/store/jlygv8k720s252qf9c0hdd2riai4a900-firefox-40.0.2/lib/firefox-40.0.2/libxul.so|4203A2CC476A7C870E652E808737C99C0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x400000129
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03b37632e0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x4
2015-08-20 20:25:37: stackwalker.cc:125: INFO: Couldn't load symbols for: /nix/store/2zl0llpq5bhhmy98dd7r7f3yrwlrh6sn-glib-2.44.1/lib/libglib-2.0.so.0|B0DD0490957BE83F93D4034AE5F6205B0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a12500
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x1d000f6ff
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x1297fffffff
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x1
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1f5f060
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x1
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03b5d47080
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x1
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03b5d47080
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x1a436a9
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0xd0015f01
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x6b93
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1f5f1c0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x1a436a9
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03d6577000
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f0100000014
2015-08-20 20:25:37: stackwalker.cc:125: INFO: Couldn't load symbols for: /nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/libpthread.so.0|2A91D7AF7CDCF65090AE16AD61389C9F0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1f5f1c0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x1
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a12618
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a1267f
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x1
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x1
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x80040154
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a12678
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03b5d47088
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f039bf25ca0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1c20680
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: stackwalker.cc:125: INFO: Couldn't load symbols for: /nix/store/ym2qf695mx3n0wvlzsfm305gmx431l03-nspr-4.10.8/lib/libnspr4.so|450271A071F8C6009303CB234236EF7B0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03d65eddc0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x1
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1f5f100
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1f611c0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1f5e3a0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a127a8
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a12a61
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03b29747a0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1f5e380
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a127e0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1f611c0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1f5f1c0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a127b0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x80004005
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03b1c77f48
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f0000000001
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1f611c0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03b5d47080
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x8000ffff
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03b4b70b50
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a127e0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a128f8
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a127a0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a12788
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a12930
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1d035c0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x100000009
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1f5f5e8
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x100050000004d
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x3f
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03b4b70b50
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03b2a892c0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03b1bbbe00
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1fda790
2015-08-20 20:25:37: stackwalker.cc:125: INFO: Couldn't load symbols for: /nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/ld-linux-x86-64.so.2|0249E3054B0F17FC07342E74803961820
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f0035323235
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a12800
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03d657e388
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03d657e390
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1fda790
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a12868
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1fa40f8
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a12930
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7f03c1fa4110
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a12868
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a128f8
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a12890
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a12930
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x7ffd43a12b00
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 20:25:37: basic_code_modules.cc:88: INFO: No module at 0x4e

(firefox:2384): Gtk-WARNING **: Das Symbol »application-pdf« konnte nicht gefunden werden,
ebenso wenig wie das Thema »hicolor«. Möglicherweise müssen Sie es installieren.
Sie können sich eine Kopie herunterladen unter:
    http://icon-theme.freedesktop.org/releases
1440154571866   addons.repository   WARN    Search failed when repopulating cache
1440154610501   addons.update-checker   WARN    HTTP Request failed for an unknown reason
1440154622801   addons.update-checker   WARN    HTTP Request failed for an unknown reason
1440154631885   addons.update-checker   WARN    Request for https://versioncheck-bg.addons.mozilla.org/update/VersionCheck.php?reqVersion=2&id={b9db16a4-6edc-47ec-a1f4-b86292ed211d}&version=5.4.1&maxAppVersion=42.*&status=userEnabled&appID={ec8030f7-c20a-464f-9b0e-13a3a9e97384}&appVersion=40.0.2&appOS=Linux&appABI=x86_64-gcc3&locale=en-US&currentAppVersion=40.0.2&updateType=112&compatMode=normal timed out
1440154631887   addons.update-checker   WARN    Request for https://versioncheck-bg.addons.mozilla.org/update/VersionCheck.php?reqVersion=2&id={73a6fe31-595d-460b-a920-fcc0f8843232}&version=2.6.9.35&maxAppVersion=41.0&status=userEnabled&appID={ec8030f7-c20a-464f-9b0e-13a3a9e97384}&appVersion=40.0.2&appOS=Linux&appABI=x86_64-gcc3&locale=en-US&currentAppVersion=40.0.2&updateType=112&compatMode=normal timed out
1440154631889   addons.update-checker   WARN    Request for https://versioncheck-bg.addons.mozilla.org/update/VersionCheck.php?reqVersion=2&id={3d7eb24f-2740-49df-8937-200b1cc08f8a}&version=1.5.18.1-signed&maxAppVersion=40.*&status=userEnabled&appID={ec8030f7-c20a-464f-9b0e-13a3a9e97384}&appVersion=40.0.2&appOS=Linux&appABI=x86_64-gcc3&locale=en-US&currentAppVersion=40.0.2&updateType=112&compatMode=normal timed out
1440154631891   addons.update-checker   WARN    Request for https://versioncheck-bg.addons.mozilla.org/update/VersionCheck.php?reqVersion=2&id=adblockpopups@jessehakanen.net&version=0.9.2.1-signed&maxAppVersion=40.*&status=userEnabled&appID={ec8030f7-c20a-464f-9b0e-13a3a9e97384}&appVersion=40.0.2&appOS=Linux&appABI=x86_64-gcc3&locale=en-US&currentAppVersion=40.0.2&updateType=112&compatMode=normal timed out
1440154636114   addons.update-checker   WARN    HTTP Request failed for an unknown reason

(firefox:2384): Gdk-CRITICAL **: IA__gdk_window_get_events: assertion 'GDK_IS_WINDOW (window)' failed

(firefox:2384): GLib-GObject-CRITICAL **: g_object_ref: assertion 'G_IS_OBJECT (object)' failed

(firefox:2384): GLib-GObject-CRITICAL **: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
WARNING: content window passed to PrivateBrowsingUtils.isWindowPrivate. Use isContentWindowPrivate instead (but only for frame scripts).
pbu_isWindowPrivate@resource://gre/modules/PrivateBrowsingUtils.jsm:25:14
nsBrowserAccess.prototype.openURI@chrome://browser/content/browser.js:15644:21
noscriptOverlay<.browserAccess.openURI@chrome://noscript/content/noscriptOverlay.js:2818:13

(firefox:2384): Gdk-CRITICAL **: IA__gdk_window_get_events: assertion 'GDK_IS_WINDOW (window)' failed

(firefox:2384): GLib-GObject-CRITICAL **: g_object_ref: assertion 'G_IS_OBJECT (object)' failed

(firefox:2384): GLib-GObject-CRITICAL **: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
zsh: segmentation fault  firefox

```
