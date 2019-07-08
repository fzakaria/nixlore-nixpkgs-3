From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: audio-recorder: Gstreamer-plugins not available
Date: Mon, 08 Jul 2019 19:25:34 +0000
Message-ID: <64456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64456
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
audio-recorder does not recognize gstreamer-plugins. manually installing them do not solve the problem. 

```sh
$ audio-recorder
(audio-recorder:5209): GStreamer-CRITICAL **: 21:18:54.090: gst_object_unref: assertion 'object != NULL' failed
Error:To support m4a format you should install Gstreamer-plugins for .
Error:Installation of Gstreamer-plugins failed (GST_INSTALL_PLUGINS_HELPER_MISSING).
Error:
(audio-recorder:5209): Gtk-WARNING **: 21:18:54.213: Could not find the icon 'audio-recorder-off-ltr'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
	http://icon-theme.freedesktop.org/releases

(audio-recorder:5209): Gdk-CRITICAL **: 21:18:54.231: gdk_window_thaw_toplevel_updates: assertion 'window->update_and_descendants_freeze_count > 0' failed

(audio-recorder:5209): GStreamer-CRITICAL **: 21:18:58.117: gst_object_unref: assertion 'object != NULL' failed
Error:To support m4a format you should install Gstreamer-plugins for .
Error:Installation of Gstreamer-plugins failed (GST_INSTALL_PLUGINS_HELPER_MISSING).
Error:
```


### Steps to reproduce
Start audio-recorder (preferable from command-line) and try to record using `M4A` format.
The cmd-line produces the error mentioned above.
Tried it on different NixOS installations.


## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.57, NixOS, 19.03.173054.754763ff4ba (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(user): `"nixos-unstable-19.09pre184359.73392e79aa6"`
 - channels(root): `"nixos-19.03.173054.754763ff4ba, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64456
