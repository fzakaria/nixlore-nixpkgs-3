From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Mon, 17 Apr 2017 14:29:33 +0000
Message-ID: <24172.c294496026@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-294496026
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding my previous comment:

While disabling `getty@tty1.service` fixed the issue on my ThinkPad T420 with Intel Graphics (NVIDIA dGPU disabled in the BIOS), it hasn't fixed it on my desktop with an NVIDIA GTX 970 and `nvidia_x11_beta`. 

I'm still using lightdm, unfortunately it breaks lock screen/session management stuff in GNOME that seems to depend on gdm (why?). I have to manually run `gnome-session-quit` to log out. `light-locker-command -l` does nothing.

```
Apr 16 16:04:50 pegasus gdm[3262]: Child process 8289 was already dead.
Apr 16 16:04:50 pegasus gdm[3262]: Unable to kill session worker process
Apr 16 16:04:51 pegasus gdm[3262]: GdmDisplay: display lasted 0.427778 seconds
Apr 16 16:04:51 pegasus gdm[3262]: Child process -8341 was already dead.
Apr 16 16:04:51 pegasus gdm[3262]: Child process 8318 was already dead.
Apr 16 16:04:51 pegasus gdm[3262]: Unable to kill session worker process
Apr 16 16:04:51 pegasus gdm[3262]: Child process -8380 was already dead.
Apr 16 16:04:51 pegasus gdm[3262]: Child process 8356 was already dead.
Apr 16 16:04:51 pegasus gdm[3262]: Unable to kill session worker process
Apr 16 16:04:51 pegasus gdm[3262]: GdmDisplay: display lasted 0.426663 seconds
Apr 16 16:04:51 pegasus gdm[3262]: Child process -8408 was already dead.
Apr 16 16:04:51 pegasus gdm[3262]: Child process 8384 was already dead.
Apr 16 16:04:51 pegasus gdm[3262]: Unable to kill session worker process
Apr 16 16:04:51 pegasus gdm[3262]: Child process -8447 was already dead.
Apr 16 16:04:51 pegasus gdm[3262]: Child process 8423 was already dead.
Apr 16 16:04:51 pegasus gdm[3262]: Unable to kill session worker process
Apr 16 16:04:52 pegasus systemd[1]: Stopping X11 Server...
Apr 16 16:04:52 pegasus gdm[3262]: GdmDisplay: display lasted 0.264471 seconds
Apr 16 16:04:52 pegasus gdm[3262]: Failed to contact accountsservice: Error calling StartServiceByName for org.freedesktop.Accounts: GDBus.Error:org.freedesktop.systemd1.ShuttingDown: Refusing activati
Apr 16 16:04:52 pegasus gdm[3262]: Child process -8475 was already dead.
Apr 16 16:04:52 pegasus gdm[3262]: Child process 8451 was already dead.
Apr 16 16:04:52 pegasus gdm[3262]: Unable to kill session worker process
Apr 16 16:04:52 pegasus gdm[3262]: gdm_display_finish: assertion 'GDM_IS_DISPLAY (self)' failed
Apr 16 16:04:52 pegasus systemd[1]: Stopped X11 Server.
```

There might be two separate issues affecting people here.
