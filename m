From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium plugins are broken
Date: Sat, 31 May 2014 21:23:17 +0000
Message-ID: <2799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2799
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's it, guys :disappointed:.

Even though I have googletalk plugin enabled, it won't show up in `about:plugins`. Actually, the only plugin in `about:plugins` is “Chromoting Viewer”.

The executable is properly wrapped and all this stuff:

```
% cat $(which chromium)                                                                                                  ~
#! /nix/store/p0vd3ydvxplbpjffkpblwj5dahcmp9ri-bash-4.2-p45/bin/bash -e
export MOZ_PLUGIN_PATH=$MOZ_PLUGIN_PATH${MOZ_PLUGIN_PATH:+:}/nix/store/c5v09mpbwd3ki5sy7m0fc9izchkjbp7b-flashplayer-11.2.202.359/lib/mozilla/plugins
export MOZ_PLUGIN_PATH=$MOZ_PLUGIN_PATH${MOZ_PLUGIN_PATH:+:}/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/lib/mozilla/plugins
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+:}/nix/store/k3a5wxrf5dl67cl2qspgp733qpmnh5av-gstreamer-0.10.36/lib
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+:}/nix/store/qvnmisgn5w118y0y64g3gc5r181qmv10-gst-plugins-base-0.10.36/lib
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+:}/nix/store/k3a5wxrf5dl67cl2qspgp733qpmnh5av-gstreamer-0.10.36/lib64
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+:}/nix/store/qvnmisgn5w118y0y64g3gc5r181qmv10-gst-plugins-base-0.10.36/lib64
export GTK_PATH=$GTK_PATH${GTK_PATH:+:}/nix/store/ny1z4pbxsq7ambsxswsaaih0h5g62vp1-libcanberra-0.30/lib/gtk-2.0/
export LD_PRELOAD=$LD_PRELOAD${LD_PRELOAD:+:}/nix/store/gbkwnigrr5np2xgzndz79z0zam52ilwm-google-talk-plugin-5.1.5.0/libexec/google/talkplugin/libpreload.so
exec /nix/store/3np55sqa91a9c2jcz5rhjm7n74rfxyif-chromium-stable-35.0.1916.114/bin/chromium "${extraFlagsArray[@]}" "$@"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2799
