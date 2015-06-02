From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM fails to start
Date: Tue, 02 Jun 2015 23:42:28 +0000
Message-ID: <8143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8143
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On advice from an IRC user who claims SDDM works for them, I decided to give it another try. Unfortunately, SDDM still does not start! The relevant log from `journalctl -u display-manager` is:

```
Jun 02 18:29:40 mugen systemd[1]: Starting X11 Server...
Jun 02 18:29:40 mugen systemd[1]: Started X11 Server.
Jun 02 18:29:40 mugen sddm[31471]: Initializing...
Jun 02 18:29:40 mugen sddm[31471]: Starting...
Jun 02 18:29:40 mugen sddm[31471]: Adding new display 0 on vt 7 ...
Jun 02 18:29:40 mugen sddm[31471]: Adding cookie to "/var/run/sddm/:0"
Jun 02 18:29:40 mugen sddm[31471]: Display server starting...
Jun 02 18:29:40 mugen sddm[31471]: Running: /nix/store/b3x2zxb05j5vg0nnbpn754bvbs5vbjwc-xserver-wrapper :0 -auth /var/run/sddm/:0 -nolisten tcp -background none -noreset vt7
Jun 02 18:29:41 mugen sddm[31471]: Signal received: SIGUSR1
Jun 02 18:29:41 mugen sddm[31471]: Running display setup script  "/nix/store/gbygkv0i55igqpb32m1qr7hd4l3x4ca7-sddm-0.11.0/share/sddm/scripts/Xsetup"
Jun 02 18:29:41 mugen sddm[31471]: Display server started.
Jun 02 18:29:41 mugen sddm[31471]: Socket server starting...
Jun 02 18:29:41 mugen sddm[31471]: Socket server started.
Jun 02 18:29:41 mugen sddm[31471]: Greeter starting...
Jun 02 18:29:41 mugen sddm-helper[31530]: [PAM] Starting...
Jun 02 18:29:41 mugen sddm-helper[31530]: [PAM] Authenticating...
Jun 02 18:29:41 mugen sddm-helper[31530]: [PAM] returning.
Jun 02 18:29:41 mugen sddm[31471]: Greeter session started successfully
Jun 02 18:29:41 mugen sddm[31471]: Auth: sddm-helper exited with 2
Jun 02 18:29:41 mugen sddm[31471]: Greeter stopped.
Jun 02 18:33:06 mugen systemd[1]: Stopping X11 Server...
Jun 02 18:33:06 mugen sddm[31471]: Signal received: SIGTERM
Jun 02 18:33:06 mugen sddm[31471]: Socket server stopping...
Jun 02 18:33:06 mugen sddm[31471]: Socket server stopped.
Jun 02 18:33:06 mugen sddm[31471]: Display server stopping...
Jun 02 18:33:06 mugen sddm[31471]: Display server stopped.
```

The most important bit seems to be `sddm-helper exited with 2` which might be related to [this issue](https://github.com/sddm/sddm/issues/371) on the SDDM issue tracker.

It would be nice to have this fixed in NixOS 15.06 because we will be shipping the Plasma 5 desktop for the first time and SDDM is the KDE team's recommended display manager.

/cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8143
