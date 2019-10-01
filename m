From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightlocker: broken on second lock activation with systemd 243
Date: Tue, 01 Oct 2019 13:07:49 +0000
Message-ID: <69399.c537027718@nixpkgs.nixlore.dev>
In-Reply-To: <69399@nixpkgs.nixlore.dev>
References: <69399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69399#issuecomment-537027718
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system with the latest commits, running `light-locker-command -l` on the second invocation has no effects. Whereas before it would show a message trying to redirect me, which only could be worked-around by using `loginctl unlock-session $foo` in another tty and switching back to vt7.

I see this in light-locker logs
```
.light-locker-w[1818]: [listener_dbus_handle_session_message] ../src/gs-listener-dbus.c:974 (08:57:25):         Received Lock request
.light-locker-w[1818]: [listener_active_changed_cb] ../src/gs-monitor.c:261 (08:57:25):         Unable to set manager active: 1
.light-locker-w[1818]: [gs_listener_set_active] ../src/gs-listener-dbus.c:344 Active-changed signal not handled
.light-locker-w[1818]: [gs_monitor_lock_screen] ../src/gs-monitor.c:71 (08:57:25):         Unable to lock the screen
```

It appears the only info I could get from `busctl` was with `busctl monitor --user` and that's on `org.freedesktop.ScreenSaver` showing the Lock method calls.
