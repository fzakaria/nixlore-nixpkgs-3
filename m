From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-update-activation-environment is broken
Date: Tue, 15 Aug 2023 12:24:34 +0000
Message-ID: <17943.c1678845592@nixpkgs.nixlore.dev>
In-Reply-To: <17943@nixpkgs.nixlore.dev>
References: <17943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17943#issuecomment-1678845592
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any guidance on getting this working in sway? I noticed fcitx5 wasn't working either, I can only get it working with X apps, 

sway is wrapped inside of a dbus-run-session, is that incorrect?

```
     dbus-update-activation-environment --systemd WAYLAND_DISPLAY \
                                                  SWAYSOCK \
                                                  XCURSOR_THEME \
                                                  XCURSOR_SIZE \
                                                  XKB_DEFAULT_RULES \
                                                  XKB_DEFAULT_MODEL \
                                                  XKB_DEFAULT_LAYOUT \
                                                  XKB_DEFAULT_VARIANT \
                                                  XKB_DEFAULT_OPTIONS \
                                                  XDG_CURRENT_DESKTOP=sway \
                                                  DISPLAY

dbus-update-activation-environment: warning: error sending to systemd: org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
```
