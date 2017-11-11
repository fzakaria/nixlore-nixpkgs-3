From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Sat, 11 Nov 2017 10:00:53 +0000
Message-ID: <29392.c343653747@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-343653747
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing this for a while and it seems stable enough.

The remaining issues I know of:
- Night Light isn't working for some reason. Unfortunately I'm not getting any error in journald when turning it on, so not sure what the problem is.

- wacom settings doesn't work properly, the overlay pops up, but there's no buttons. I'm getting this stacktrace in the journal log when activating the overlay by clicking `Map Buttons...` (seems like it's unable to find some image or something). Closing the overlay and clicking the button again will crash gnome shell. (this is an issue with 3.24 too I'm pretty sure).
```
JS ERROR: Error: Unsupported type (null), deriving from fundamental (null)
                                        set image@resource:///org/gnome/shell/ui/padOsd.js:331:13
                                        _parent@resource:///org/gnome/gjs/modules/_legacy.js:39:12
                                        PadDiagram<._init@resource:///org/gnome/shell/ui/padOsd.js:315:9
                                        wrapper@resource:///org/gnome/gjs/modules/_legacy.js:82:22
                                        PadOsd<._init@resource:///org/gnome/shell/ui/padOsd.js:697:28
                                        wrapper@resource:///org/gnome/gjs/modules/_legacy.js:82:22
                                        _Base.prototype._construct@resource:///org/gnome/gjs/modules/_legacy.js:18:5
                                        Class.prototype._construct/newClass@resource:///org/gnome/gjs/modules/_legacy.js:114:32
                                        WindowManager<._showPadOsd@resource:///org/gnome/shell/ui/windowManager.js:997:31
                                        wrapper@resource:///org/gnome/gjs/modules/_legacy.js:82:22
                                        PadOsdService<.ShowAsync@resource:///org/gnome/shell/ui/padOsd.js:992:9
                                        wrapper@resource:///org/gnome/gjs/modules/_legacy.js:82:22
                                        _handleMethodCall@resource:///org/gnome/gjs/modules/overrides/Gio.js:300:9
                                        _wrapJSObject/<@resource:///org/gnome/gjs/modules/overrides/Gio.js:331:16
```
