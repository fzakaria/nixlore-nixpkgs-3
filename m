From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lightdm has no session types configured in nixos-unstable
Date: Mon, 09 Sep 2019 15:12:19 +0000
Message-ID: <68360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68360
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated by NixOS machine to nixos-unstable @ 4e60699fa727e4a0f9a3e78948012f86da32cfef today, but unfortunately that update broke `lightdm`. The display manager has lost all configured session types -- most importantly the `xterm` session type I normally use to log in. As a result, I can no longer log in. Lightdm accepts my passwords, but fails to initialize a session. Logins work fine in the previous NixOS version 3f4144c30a6.

The system log says not much, I'm afraid. I all saw is this:

~~~
systemd[1]: display-manager.service: Preparation of eBPF accounting maps failed: Operation not permitted
systemd[1]: Starting X11 Server...
systemd[1]: Started X11 Server.
lightdm[1681]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
systemd[1]: Stopping X11 Server...
lightdm[1529]: Session pid=1704: Error writing to session: Broken pipe
lightdm[1529]: Session pid=1704: Error writing to session: Broken pipe
lightdm[1529]: Session pid=1704: Error writing to session: Broken pipe
lightdm[1529]: Session pid=1704: Error writing to session: Broken pipe
lightdm[1529]: Session pid=1704: Error writing to session: Broken pipe
lightdm[1529]: Session pid=1704: Error writing to session: Broken pipe
lightdm[1529]: Session pid=1704: Error writing to session: Broken pipe
lightdm[1529]: Session pid=1704: Error writing to session: Broken pipe
display-manager[1529]: Failed to get D-Bus connection
systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: display-manager.service: Failed with result 'exit-code'.
systemd[1]: Stopped X11 Server.
systemd[1]: display-manager.service: Consumed 1.826s CPU time.
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68360
