From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3 crashes on startup when AppArmor is enabled
Date: Sat, 18 Jan 2020 12:53:55 +0000
Message-ID: <77968.c575896034@nixpkgs.nixlore.dev>
In-Reply-To: <77968@nixpkgs.nixlore.dev>
References: <77968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77968#issuecomment-575896034
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, I'm sorry -- upon trying to reproduce everything mysteriously works; probably some other config change was interfering. Closing this as a false report.

That said, interestingly, the real-time wrapper doesn't seem to actually work:
```
Jan 18 12:50:58 renko .gnome-shell-wr[8301]: Failed to obtain high priority context
Jan 18 12:50:58 renko .gnome-shell-wr[8301]: Failed to obtain high priority context
Jan 18 12:50:58 renko .gnome-shell-wr[8301]: Failed to set RT scheduler: Operation not permitted
```

I don't know whether that's because it's not using the user `gnome-shell-wayland.service` due to me starting the session manually (I get errors about falling back to non-systemd-based startup because of dbus not finding `org.freedesktop.systemd1` when starting GNOME, for reasons I haven't yet been able to figure out), or whether the approach is just broken, but I figured I should note the observed behaviour at least.
