From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Login fails with lightdm
Date: Tue, 19 May 2015 11:48:35 +0000
Message-ID: <7902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7902
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With current nixos-unstable channel, login fails with lightdm. After entering the pwd I'm thrown back to lightdm.

Relevant log:

> mai 17 17:37:28 leaf systemd[1]: Starting X11 Server...
> mai 17 17:37:28 leaf systemd[1]: Started X11 Server.
> mai 17 17:37:28 leaf display-manager-start[1263]: *\* (lightdm:1263): WARNING *_: Error getting user list from org.freedesktop.Accounts: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Accounts was not provided by any .service files
> mai 17 17:37:28 leaf display-manager-start[1263]: *_ (lightdm:1263): WARNING *_: Could not delete unused user data directory /var/lib/lightdm-data/.cache: Failed to execute child process "/bin/rm" (No such file or directory)
> mai 17 17:37:28 leaf display-manager-start[1263]: *_ (lightdm:1263): WARNING *_: Could not delete unused user data directory /var/lib/lightdm-data/.Xauthority: Failed to execute child process "/bin/rm" (No such file or directory)
> mai 17 17:37:28 leaf display-manager-start[1263]: *_ (lightdm:1263): WARNING *_: Could not delete unused user data directory /var/lib/lightdm-data/lightdm: Failed to execute child process "/bin/rm" (No such file or directory)
> mai 17 17:37:28 leaf display-manager-start[1263]: *_ (lightdm:1263): CRITICAL *_: session_get_login1_session_id: assertion 'session != NULL' failed
> mai 17 17:37:28 leaf display-manager-start[1263]: *_ (process:1282): WARNING *_: Error getting user list from org.freedesktop.Accounts: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Accounts was not provided by any .service files
> mai 17 17:37:28 leaf lightdm[1282]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
> mai 17 17:37:39 leaf display-manager-start[1263]: *_ (process:1307): WARNING **: Error getting user list from org.freedesktop.Accounts: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Accounts was not provided by any .service files
> mai 17 17:37:39 leaf systemd[1]: display-manager.service: main process exited, code=killed, status=6/ABRT
> mai 17 17:37:39 leaf lightdm[1307]: PAM pam_putenv: no variable indicated
> mai 17 17:37:39 leaf lightdm[1307]: PAM pam_putenv: no variable indicated
> mai 17 17:37:39 leaf lightdm[1307]: PAM pam_putenv: no variable indicated
> mai 17 17:37:39 leaf lightdm[1307]: PAM pam_putenv: no variable indicated
> mai 17 17:37:39 leaf lightdm[1307]: PAM pam_putenv: no variable indicated
> mai 17 17:37:39 leaf lightdm[1307]: PAM pam_putenv: no variable indicated
> mai 17 17:37:39 leaf lightdm[1307]: PAM pam_putenv: no variable indicated
> mai 17 17:37:39 leaf lightdm[1307]: PAM pam_putenv: no variable indicated
> mai 17 17:37:39 leaf systemd[1]: Unit display-manager.service entered failed state.
> mai 17 17:37:39 leaf systemd[1]: display-manager.service failed.
> mai 17 17:37:39 leaf systemd[1]: display-manager.service holdoff time over, scheduling restart.
> mai 17 17:37:39 leaf systemd[1]: Stopping X11 Server...
> mai 17 17:37:39 leaf systemd[1]: Starting X11 Server...

I tried with latest master and I'm not even thrown back to lightdm, I get stuck with a black screen. I can login with no problem for example with slim.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7902
