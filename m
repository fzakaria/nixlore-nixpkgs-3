From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium plugins are broken
Date: Sun, 01 Jun 2014 18:29:52 +0000
Message-ID: <2799.c44784984@nixpkgs.nixlore.dev>
In-Reply-To: <2799@nixpkgs.nixlore.dev>
References: <2799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2799#issuecomment-44784984
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem. If I start `chromium` with `--enable-logging --v=1` the `chrome_debug.log` gets created:

```
[22697:22697:0601/202235:VERBOSE1:breakpad_linux.cc(1503)] Breakpad disabled
[1:1:0601/202235:VERBOSE1:zygote_main_linux.cc(469)] ZygoteMain: fork delegate is NULL
[1:1:0601/202235:VERBOSE3:nss_util.cc(1016)] NSS libraries loaded.
[22697:22697:0601/202235:VERBOSE1:gpu_info_collector_x11.cc(114)] Failed to locate libpci
[22697:22697:0601/202235:VERBOSE1:pref_proxy_config_tracker_impl.cc(148)] 0x59eeb006600: set chrome proxy config service to 0x59eeb0a16e0
[22697:22697:0601/202235:VERBOSE1:pref_proxy_config_tracker_impl.cc(277)] 0x59eeb006600: Done pushing proxy to UpdateProxyConfig
[22697:22697:0601/202235:VERBOSE1:plugin_service_impl.cc(240)] Watching for changes in: /nix/store/89iqvdv8561zl5pyq329dnhwf51pqvzj-chromium-35.0.1916.114/libexec/chrom
ium/plugins
[22697:22697:0601/202235:VERBOSE1:plugin_service_impl.cc(240)] Watching for changes in: /home/brodul/.nix-profile/lib/mozilla/plugins
[22697:22697:0601/202235:VERBOSE1:plugin_service_impl.cc(240)] Watching for changes in: /nix/var/nix/profiles/default/lib/mozilla/plugins
[22697:22697:0601/202235:VERBOSE1:plugin_service_impl.cc(240)] Watching for changes in: /run/current-system/sw/lib/mozilla/plugins
[22697:22697:0601/202235:VERBOSE1:plugin_service_impl.cc(240)] Watching for changes in: /nix/store/rfzbz79gcg6q465zlhh1pywpiv0g6njr-flashplayer-11.2.202.359/lib/mozilla
/plugins
[22697:22697:0601/202235:VERBOSE1:plugin_service_impl.cc(240)] Watching for changes in: /nix/store/5fl7pxp5m820rx41xz706km1jqykn3xa-google-talk-plugin-5.1.5.0/lib/mozil
la/plugins
[22697:22697:0601/202235:VERBOSE1:plugin_service_impl.cc(240)] Watching for changes in: /home/brodul/.mozilla/plugins
[22697:22697:0601/202235:VERBOSE1:plugin_service_impl.cc(240)] Watching for changes in: /usr/lib/browser-plugins
[22697:22697:0601/202235:VERBOSE1:plugin_service_impl.cc(240)] Watching for changes in: /usr/lib/mozilla/plugins
[22697:22697:0601/202235:VERBOSE1:plugin_service_impl.cc(240)] Watching for changes in: /usr/lib/firefox/plugins
[22697:22697:0601/202235:VERBOSE1:plugin_service_impl.cc(240)] Watching for changes in: /usr/lib/xulrunner-addons/plugins
[22697:22697:0601/202235:VERBOSE1:plugin_service_impl.cc(240)] Watching for changes in: /usr/lib64/browser-plugins
[22697:22697:0601/202235:VERBOSE1:plugin_service_impl.cc(240)] Watching for changes in: /usr/lib64/mozilla/plugins
[22697:22697:0601/202235:VERBOSE1:plugin_service_impl.cc(240)] Watching for changes in: /usr/lib64/firefox/plugins
[22697:22697:0601/202235:VERBOSE1:plugin_service_impl.cc(240)] Watching for changes in: /usr/lib64/xulrunner-addons/plugins
[22697:22697:0601/202235:VERBOSE1:statistics_recorder.cc(295)] Collections of all histograms
...
```

The flash and the google plugins exist in store.
