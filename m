From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_nixos/xserver:_Changed_xrandrHeads_to_support_corre?= =?utf-8?q?sponding_monitor_s=E2=80=A6?=
Date: Mon, 14 Mar 2016 13:10:52 +0000
Message-ID: <13916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13916
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a breaking change (actually it is no longer breaking) to `services.xserver.xrandrHeads`, however it is a necessary change. This allows xrandrHeads to support per-monitor section configuation in Xorg.conf. There's currently no other way to set the primary monitor or per monitor section configuration when using the `xrandrHeads` option.

Requested by: https://github.com/NixOS/nixpkgs/issues/7463

What it fixes:

When you multiple monitors setup. By default, the first monitor detected by `xrandr` is set to the primary monitor. However this may not be the monitor you need to be set as primary. In fact this monitor set to primary may in fact be disconnected. Which is exactly what happened to me. This has affected 3 programs for me:
1. XMonad  - gets confused with `Super + {w,e,r}`
2. SDDM - puts the login screen on the wrong monitor, and does not currently duplicate the login screen on all monitors
3. XMobar - puts the xmobar on the wrong monitor, as it only puts the taskbar on the primary monitor

This PR fixes all of the above 3 problems (Xmonad is no longer confused, SDDM puts the login screen on my primary monitor (laptop), Xmobar is working. It is simple to use. And simple to change. Previously you would do something like:

```
services.xserver.xrandrHeads = [ "DP-0" "HDMI-0" ];
```

Now you can do:

```
services.xserver.xrandrHeads = {
    DP-0 =  ''
        Option "Primary" "true"
    '';
    HDMI-0 = "";
};
```

The reason why I did this, is to allow other per-monitor configuration options when using xrandrHeads (such as per-monitor DPI in the future). Note that the `services.xserver.monitorSection` setting does not work in conjunction with `xrandrHeads`.

I have tested this in current 15.09-small and it works.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13916
base-commit: d2387e3c4a71ee83f29733710bd9af7ca0a7ce49
