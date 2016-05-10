From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/xserver: Changed xrandrHeads to support corresponding monitor section configuration in Xorg
Date: Tue, 10 May 2016 11:30:25 +0000
Message-ID: <15353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15353
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See previous PR: https://github.com/NixOS/nixpkgs/pull/13916

> This is a breaking change (actually it is no longer breaking) to `services.xserver.xrandrHeads`, however it is a necessary change. This allows xrandrHeads to support per-monitor section configuation in Xorg.conf. There's currently no other way to set the primary monitor or per monitor section configuration when using the `xrandrHeads` option.
> 
> Requested by: https://github.com/NixOS/nixpkgs/issues/7463
> 
> What it fixes:
> 
> When you multiple monitors setup. By default, the first monitor detected by `xrandr` is set to the primary monitor. However this may not be the monitor you need to be set as primary. In fact this monitor set to primary may in fact be disconnected. Which is exactly what happened to me. This has affected 3 programs for me:
> 1. XMonad  - gets confused with `Super + {w,e,r}`
> 2. SDDM - puts the login screen on the wrong monitor, and does not currently duplicate the login screen on all monitors
> 3. XMobar - puts the xmobar on the wrong monitor, as it only puts the taskbar on the primary monitor
> 
> This PR fixes all of the above 3 problems (Xmonad is no longer confused, SDDM puts the login screen on my primary monitor (laptop), Xmobar is working. It is simple to use. And simple to change. Previously you would do something like:
> 
> ```
> services.xserver.xrandrHeads = [ "DP-0" "HDMI-0" ];
> ```
> 
> Now you can do:
> 
> ```
> services.xserver.xrandrHeads = {
>     DP-0 =  ''
>         Option "Primary" "true"
>     '';
>     HDMI-0 = "";
> };
> ```
> 
> The reason why I did this, is to allow other per-monitor configuration options when using xrandrHeads (such as per-monitor DPI in the future). Note that the `services.xserver.monitorSection` setting does not work in conjunction with `xrandrHeads`.
> 
> I have tested this in current 15.09-small and it works.

Current usage is actually compatible with existing configuration. Here's the example:

```
services.xserver.xrandrHeads = [ "HDMI-0" { output = "DVI-0"; primary = true; monitorConfig = ""; } ];
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15353
base-commit: 1b3282d52db210757e8c0b4bea819145a501bff9
