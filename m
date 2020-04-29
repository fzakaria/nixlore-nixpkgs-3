From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: After upgrade to NixOS 20.03, desktop session "none+xmonad" does not reset root window
Date: Wed, 29 Apr 2020 17:15:12 +0000
Message-ID: <86338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86338
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

I normally use Xmonad without a session manager (option "none+xmonad" at the greeter).
After upgrading to 20.03, my system _appears to hang_ on login.

I can work around this by selecting either "xterm+xmonad" or "plasma5+xmonad" at the greeter.
I can also work around this by going back to the previous NixOS version, 19.09.

**To Reproduce**
Steps to reproduce the behavior:
1. Upgrade to NixOS 20.03.
2. Reboot.
3. At the greeter, from the "desktop session" menu, select "none+xmonad".
4. Log in.
5. The login screen stays up, giving the user the impression that XMonad or X11 or something has hung. **However, the XMonad key bindings do work, and you can launch apps as normal.**

**Expected behavior**

At step 5, I expect the login screen to be replaced with the default black background screen.

**Screenshots**
Not applicable.

**Additional context**
When I thought the system had hung, I launched a terminal using Alt+F1. I ran `journalctl` and captured the output. It's a big file, so here are just the '(EE)' messages. I can provide more of that file if desired.
```
Dec 15 02:02:39 nixos X[1036]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 15 02:02:40 nixos X[1036]: (EE) Screen 0 deleted because of no matching config section.
Dec 15 02:05:53 nixos X[1446]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 15 02:05:53 nixos X[1446]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Dec 15 02:05:53 nixos X[1446]: (EE) Screen 0 deleted because of no matching config section.
Dec 15 02:05:53 nixos X[1446]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Dec 15 02:07:44 nixos X[1010]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 15 02:07:45 nixos X[1010]: (EE) Screen 0 deleted because of no matching config section.
Dec 15 02:12:36 nixos X[1533]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 15 02:12:36 nixos X[1533]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Dec 15 02:12:36 nixos X[1533]: (EE) Screen 0 deleted because of no matching config section.
Dec 15 02:12:36 nixos X[1533]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Dec 15 02:14:24 nixos X[1009]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 15 02:14:25 nixos X[1009]: (EE) Screen 0 deleted because of no matching config section.
Dec 22 16:20:33 nixos X[1001]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 22 16:20:34 nixos X[1001]: (EE) Screen 0 deleted because of no matching config section.
Jan 01 16:55:17 nixos X[1117]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 01 16:55:17 nixos X[1117]: (EE) Screen 0 deleted because of no matching config section.
Jan 02 07:15:36 nixos X[1004]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 02 07:15:37 nixos X[1004]: (EE) Screen 0 deleted because of no matching config section.
Jan 04 07:23:07 nixos X[1006]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 04 07:23:08 nixos X[1006]: (EE) Screen 0 deleted because of no matching config section.
Jan 12 18:02:37 nixos X[1004]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 12 18:02:38 nixos X[1004]: (EE) Screen 0 deleted because of no matching config section.
Jan 18 19:39:43 wombat9000 X[1010]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 18 19:39:44 wombat9000 X[1010]: (EE) Screen 0 deleted because of no matching config section.
Jan 26 20:34:59 wombat9000 X[1007]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 26 20:35:00 wombat9000 X[1007]: (EE) Screen 0 deleted because of no matching config section.
Jan 30 18:26:36 wombat9000 X[12643]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 30 18:26:36 wombat9000 X[12643]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Jan 30 18:26:37 wombat9000 X[12643]: (EE) Screen 0 deleted because of no matching config section.
Jan 30 18:26:37 wombat9000 X[12643]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Feb 02 23:55:39 wombat9000 X[1000]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 02 23:55:40 wombat9000 X[1000]: (EE) Screen 0 deleted because of no matching config section.
Feb 13 03:17:55 wombat9000 X[7260]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 13 03:17:55 wombat9000 X[7260]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Feb 13 03:17:55 wombat9000 X[7260]: (EE) Screen 0 deleted because of no matching config section.
Feb 13 03:17:55 wombat9000 X[7260]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Feb 15 10:40:12 wombat9000 X[1009]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 15 10:40:13 wombat9000 X[1009]: (EE) Screen 0 deleted because of no matching config section.
Mar 08 20:38:02 wombat9000 X[1011]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 08 20:38:03 wombat9000 X[1011]: (EE) Screen 0 deleted because of no matching config section.
Mar 11 18:16:46 wombat9000 X[7898]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 11 18:16:46 wombat9000 X[7898]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Mar 11 18:16:46 wombat9000 X[7898]: (EE) Screen 0 deleted because of no matching config section.
Mar 11 18:16:46 wombat9000 X[7898]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Mar 16 20:04:57 wombat9000 X[1003]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 16 20:04:58 wombat9000 X[1003]: (EE) Screen 0 deleted because of no matching config section.
Mar 17 19:03:00 wombat9000 X[1003]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 17 19:03:01 wombat9000 X[1003]: (EE) Screen 0 deleted because of no matching config section.
Mar 30 21:33:58 wombat9000 X[1011]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 30 21:33:59 wombat9000 X[1011]: (EE) Screen 0 deleted because of no matching config section.
Apr 22 22:00:08 wombat9000 X[32349]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 22 22:00:08 wombat9000 X[32349]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 22 22:00:08 wombat9000 X[32349]: (EE) Screen 0 deleted because of no matching config section.
Apr 22 22:00:08 wombat9000 X[32349]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 26 20:30:34 wombat9000 X[1024]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 26 20:30:34 wombat9000 X[1024]: (EE) Screen 0 deleted because of no matching config section.
Apr 26 20:33:22 wombat9000 X[1026]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 26 20:33:22 wombat9000 X[1026]: (EE) Screen 0 deleted because of no matching config section.
May 11 08:41:05 wombat9000 X[1024]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
May 11 08:41:05 wombat9000 X[1024]: (EE) Screen 0 deleted because of no matching config section.
May 11 08:45:17 wombat9000 X[1016]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
May 11 08:45:18 wombat9000 X[1016]: (EE) Screen 0 deleted because of no matching config section.
May 23 18:32:12 wombat9000 X[1013]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
May 23 18:32:12 wombat9000 X[1013]: (EE) Screen 0 deleted because of no matching config section.
Jun 03 11:59:29 wombat9000 X[31936]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jun 03 11:59:29 wombat9000 X[31936]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Jun 03 11:59:29 wombat9000 X[31936]: (EE) Screen 0 deleted because of no matching config section.
Jun 03 11:59:29 wombat9000 X[31936]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Jun 07 22:35:06 wombat9000 X[1064]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jun 07 22:35:06 wombat9000 X[1064]: (EE) Screen 0 deleted because of no matching config section.
Jun 21 17:50:33 wombat9000 X[1066]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jun 21 17:50:33 wombat9000 X[1066]: (EE) Screen 0 deleted because of no matching config section.
Jun 29 15:39:24 wombat9000 X[19191]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jun 29 15:39:24 wombat9000 X[19191]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Jun 29 15:39:24 wombat9000 X[19191]: (EE) Screen 0 deleted because of no matching config section.
Jun 29 15:39:25 wombat9000 X[19191]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Jun 29 15:39:58 wombat9000 X[1035]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jun 29 15:39:58 wombat9000 X[1035]: (EE) Screen 0 deleted because of no matching config section.
Jul 22 18:02:38 wombat9000 X[16327]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jul 22 18:02:38 wombat9000 X[16327]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Jul 22 18:02:38 wombat9000 X[16327]: (EE) Screen 0 deleted because of no matching config section.
Jul 22 18:02:38 wombat9000 X[16327]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Aug 16 13:42:08 wombat9000 X[1038]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Aug 16 13:42:09 wombat9000 X[1038]: (EE) Screen 0 deleted because of no matching config section.
Aug 16 13:45:22 wombat9000 X[1038]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Aug 16 13:45:22 wombat9000 X[1038]: (EE) Screen 0 deleted because of no matching config section.
Aug 16 14:05:31 wombat9000 X[1053]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Aug 16 14:05:31 wombat9000 X[1053]: (EE) Screen 0 deleted because of no matching config section.
Aug 16 14:59:07 wombat9000 X[31147]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Aug 16 14:59:07 wombat9000 X[31147]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Aug 16 14:59:07 wombat9000 X[31147]: (EE) Screen 0 deleted because of no matching config section.
Aug 16 14:59:07 wombat9000 X[31147]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Aug 16 14:59:43 wombat9000 X[1034]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Aug 16 14:59:44 wombat9000 X[1034]: (EE) Screen 0 deleted because of no matching config section.
Aug 19 18:53:25 wombat9000 X[1322]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Aug 19 18:53:25 wombat9000 X[1322]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Aug 19 18:53:25 wombat9000 X[1322]: (EE) Screen 0 deleted because of no matching config section.
Aug 19 18:53:25 wombat9000 X[1322]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Aug 30 14:59:33 wombat9000 X[1043]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Aug 30 14:59:33 wombat9000 X[1043]: (EE) Screen 0 deleted because of no matching config section.
Aug 30 18:55:00 wombat9000 X[10121]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Aug 30 18:55:00 wombat9000 X[10121]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Aug 30 18:55:00 wombat9000 X[10121]: (EE) Screen 0 deleted because of no matching config section.
Aug 30 18:55:01 wombat9000 X[10121]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Aug 30 18:55:42 wombat9000 X[1041]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Aug 30 18:55:42 wombat9000 X[1041]: (EE) Screen 0 deleted because of no matching config section.
Sep 09 16:30:57 wombat9000 X[618]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Sep 09 16:30:57 wombat9000 X[618]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Sep 09 16:30:57 wombat9000 X[618]: (EE) Screen 0 deleted because of no matching config section.
Sep 09 16:30:57 wombat9000 X[618]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Sep 14 22:34:32 wombat9000 X[1037]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Sep 14 22:34:32 wombat9000 X[1037]: (EE) Screen 0 deleted because of no matching config section.
Sep 14 22:36:10 wombat9000 X[1027]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Sep 14 22:36:11 wombat9000 X[1027]: (EE) Screen 0 deleted because of no matching config section.
Sep 23 16:50:29 wombat9000 X[380]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Sep 23 16:50:29 wombat9000 X[380]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Sep 23 16:50:29 wombat9000 X[380]: (EE) Screen 0 deleted because of no matching config section.
Sep 23 16:50:29 wombat9000 X[380]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Sep 27 15:50:29 wombat9000 X[1045]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Sep 27 15:50:30 wombat9000 X[1045]: (EE) Screen 0 deleted because of no matching config section.
Oct 11 15:19:07 wombat9000 X[1036]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Oct 11 15:19:08 wombat9000 X[1036]: (EE) Screen 0 deleted because of no matching config section.
Oct 11 15:26:33 wombat9000 X[1044]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Oct 11 15:26:34 wombat9000 X[1044]: (EE) Screen 0 deleted because of no matching config section.
Oct 20 16:45:14 wombat9000 X[22834]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Oct 20 16:45:14 wombat9000 X[22834]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Oct 20 16:45:14 wombat9000 X[22834]: (EE) Screen 0 deleted because of no matching config section.
Oct 20 16:45:14 wombat9000 X[22834]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Nov 07 16:51:55 wombat9000 X[1033]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Nov 07 16:51:56 wombat9000 X[1033]: (EE) Screen 0 deleted because of no matching config section.
Nov 18 14:28:39 wombat9000 X[28314]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Nov 18 14:28:39 wombat9000 X[28314]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Nov 18 14:28:39 wombat9000 X[28314]: (EE) Screen 0 deleted because of no matching config section.
Nov 18 14:28:39 wombat9000 X[28314]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Nov 21 17:09:06 wombat9000 X[994]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Nov 21 17:09:06 wombat9000 X[994]: (EE) Screen 0 deleted because of no matching config section.
Dec 02 17:53:59 wombat9000 X[23184]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 02 17:53:59 wombat9000 X[23184]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Dec 02 17:53:59 wombat9000 X[23184]: (EE) Screen 0 deleted because of no matching config section.
Dec 02 17:53:59 wombat9000 X[23184]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Dec 07 23:17:27 wombat9000 X[996]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 07 23:17:27 wombat9000 X[996]: (EE) Screen 0 deleted because of no matching config section.
Dec 15 19:37:10 wombat9000 X[2483]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 15 19:37:10 wombat9000 X[2483]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Dec 15 19:37:11 wombat9000 X[2483]: (EE) Screen 0 deleted because of no matching config section.
Dec 15 19:37:11 wombat9000 X[2483]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Dec 15 19:37:11 wombat9000 X[2483]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Dec 15 19:37:11 wombat9000 X[2483]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Dec 19 17:38:10 wombat9000 X[988]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 19 17:38:11 wombat9000 X[988]: (EE) Screen 0 deleted because of no matching config section.
Dec 19 17:38:11 wombat9000 X[988]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Dec 19 17:38:11 wombat9000 X[988]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Dec 19 17:41:04 wombat9000 X[990]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 19 17:41:04 wombat9000 X[990]: (EE) Screen 0 deleted because of no matching config section.
Dec 19 17:41:05 wombat9000 X[990]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Dec 19 17:41:05 wombat9000 X[990]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Dec 19 17:57:23 wombat9000 X[990]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Dec 19 17:57:23 wombat9000 X[990]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Dec 29 20:19:24 wombat9000 X[976]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 29 20:19:25 wombat9000 X[976]: (EE) Screen 0 deleted because of no matching config section.
Dec 29 22:05:11 wombat9000 X[971]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 29 22:05:11 wombat9000 X[971]: (EE) Screen 0 deleted because of no matching config section.
Dec 30 07:34:44 wombat9000 X[978]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 30 07:34:44 wombat9000 X[978]: (EE) Screen 0 deleted because of no matching config section.
Dec 30 18:37:50 wombat9000 X[981]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 30 18:37:50 wombat9000 X[981]: (EE) Screen 0 deleted because of no matching config section.
Dec 30 20:25:21 wombat9000 X[10185]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 30 20:25:21 wombat9000 X[10185]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Dec 30 20:25:21 wombat9000 X[10185]: (EE) Screen 0 deleted because of no matching config section.
Dec 30 20:25:21 wombat9000 X[10185]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Dec 31 16:18:31 wombat9000 X[994]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 31 16:18:32 wombat9000 X[994]: (EE) Screen 0 deleted because of no matching config section.
Dec 31 18:14:12 wombat9000 X[14778]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 31 18:14:12 wombat9000 X[14778]: (EE) Screen 0 deleted because of no matching config section.
Dec 31 18:15:02 wombat9000 X[989]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Dec 31 18:15:02 wombat9000 X[989]: (EE) Screen 0 deleted because of no matching config section.
Jan 02 20:25:07 wombat9000 X[980]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 02 20:25:08 wombat9000 X[980]: (EE) Screen 0 deleted because of no matching config section.
Jan 09 22:01:36 wombat9000 X[974]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 09 22:01:37 wombat9000 X[974]: (EE) Screen 0 deleted because of no matching config section.
Jan 11 02:43:02 wombat9000 X[989]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 11 02:43:02 wombat9000 X[989]: (EE) Screen 0 deleted because of no matching config section.
Jan 11 02:44:56 wombat9000 X[1010]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 11 02:44:57 wombat9000 X[1010]: (EE) Screen 0 deleted because of no matching config section.
Jan 13 16:10:30 wombat9000 X[11289]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 13 16:10:30 wombat9000 X[11289]: (EE) Screen 0 deleted because of no matching config section.
Jan 16 18:01:49 wombat9000 X[1004]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 16 18:01:49 wombat9000 X[1004]: (EE) Screen 0 deleted because of no matching config section.
Jan 16 18:07:05 wombat9000 X[1001]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 16 18:07:05 wombat9000 X[1001]: (EE) Screen 0 deleted because of no matching config section.
Jan 19 17:19:03 wombat9000 X[25204]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Jan 19 17:19:03 wombat9000 X[25204]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Jan 19 17:19:03 wombat9000 X[25204]: (EE) Screen 0 deleted because of no matching config section.
Jan 19 17:19:04 wombat9000 X[25204]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Feb 09 15:30:04 wombat9000 X[1004]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 09 15:30:04 wombat9000 X[1004]: (EE) Screen 0 deleted because of no matching config section.
Feb 09 15:40:05 wombat9000 X[1010]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 09 15:40:05 wombat9000 X[1010]: (EE) Screen 0 deleted because of no matching config section.
Feb 10 17:32:39 wombat9000 X[30817]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 10 17:32:39 wombat9000 X[30817]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Feb 10 17:32:39 wombat9000 X[30817]: (EE) Screen 0 deleted because of no matching config section.
Feb 10 17:32:39 wombat9000 X[30817]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Feb 14 17:31:27 wombat9000 X[998]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 14 17:31:28 wombat9000 X[998]: (EE) Screen 0 deleted because of no matching config section.
Feb 14 17:33:13 wombat9000 X[1006]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 14 17:33:13 wombat9000 X[1006]: (EE) Screen 0 deleted because of no matching config section.
Feb 15 13:43:06 wombat9000 X[30677]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 15 13:43:06 wombat9000 X[30677]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Feb 15 13:43:06 wombat9000 X[30677]: (EE) Screen 0 deleted because of no matching config section.
Feb 15 13:43:06 wombat9000 X[30677]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Feb 17 14:54:47 wombat9000 X[1012]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 17 14:54:47 wombat9000 X[1012]: (EE) Screen 0 deleted because of no matching config section.
Feb 17 15:32:29 wombat9000 X[3119]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 17 15:32:29 wombat9000 X[3119]: (EE) Screen 0 deleted because of no matching config section.
Feb 26 12:39:18 wombat9000 X[1012]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 26 12:39:19 wombat9000 X[1012]: (EE) Screen 0 deleted because of no matching config section.
Feb 26 14:00:10 wombat9000 X[17418]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 26 14:00:10 wombat9000 X[17418]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Feb 26 14:00:10 wombat9000 X[17418]: (EE) Screen 0 deleted because of no matching config section.
Feb 26 14:00:10 wombat9000 X[17418]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Feb 26 14:00:58 wombat9000 X[1003]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 26 14:00:59 wombat9000 X[1003]: (EE) Screen 0 deleted because of no matching config section.
Feb 26 14:21:24 wombat9000 X[1009]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 26 14:21:25 wombat9000 X[1009]: (EE) Screen 0 deleted because of no matching config section.
Feb 26 17:23:08 wombat9000 X[21511]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 26 17:23:08 wombat9000 X[21511]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Feb 26 17:23:08 wombat9000 X[21511]: (EE) Screen 0 deleted because of no matching config section.
Feb 26 17:23:08 wombat9000 X[21511]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Feb 28 19:49:33 wombat9000 X[1006]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 28 19:49:33 wombat9000 X[1006]: (EE) Screen 0 deleted because of no matching config section.
Feb 29 01:01:43 wombat9000 X[32297]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 29 01:01:43 wombat9000 X[32297]: (EE) Screen 0 deleted because of no matching config section.
Feb 29 19:12:54 wombat9000 X[1008]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Feb 29 19:12:54 wombat9000 X[1008]: (EE) Screen 0 deleted because of no matching config section.
Mar 01 00:11:54 wombat9000 X[10714]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 01 00:11:54 wombat9000 X[10714]: (EE) Screen 0 deleted because of no matching config section.
Mar 01 16:36:02 wombat9000 X[1005]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 01 16:36:02 wombat9000 X[1005]: (EE) Screen 0 deleted because of no matching config section.
Mar 01 20:58:22 wombat9000 X[30540]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 01 20:58:22 wombat9000 X[30540]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Mar 01 20:58:22 wombat9000 X[30540]: (EE) Screen 0 deleted because of no matching config section.
Mar 01 20:58:23 wombat9000 X[30540]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Mar 07 20:07:22 wombat9000 X[1008]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 07 20:07:22 wombat9000 X[1008]: (EE) Screen 0 deleted because of no matching config section.
Mar 09 17:02:16 wombat9000 X[19846]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 09 17:02:16 wombat9000 X[19846]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Mar 09 17:02:16 wombat9000 X[19846]: (EE) Screen 0 deleted because of no matching config section.
Mar 09 17:02:17 wombat9000 X[19846]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Mar 13 20:52:55 wombat9000 X[1012]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 13 20:52:56 wombat9000 X[1012]: (EE) Screen 0 deleted because of no matching config section.
Mar 15 19:55:12 wombat9000 X[29116]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 15 19:55:12 wombat9000 X[29116]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Mar 15 19:55:13 wombat9000 X[29116]: (EE) Screen 0 deleted because of no matching config section.
Mar 15 19:55:13 wombat9000 X[29116]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Mar 16 16:47:07 wombat9000 X[1007]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 16 16:47:08 wombat9000 X[1007]: (EE) Screen 0 deleted because of no matching config section.
Mar 17 21:05:42 wombat9000 X[1647]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 17 21:05:42 wombat9000 X[1647]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Mar 17 21:05:42 wombat9000 X[1647]: (EE) Screen 0 deleted because of no matching config section.
Mar 17 21:05:43 wombat9000 X[1647]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Mar 18 13:43:56 wombat9000 X[1006]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 18 13:43:56 wombat9000 X[1006]: (EE) Screen 0 deleted because of no matching config section.
Mar 21 22:45:32 wombat9000 X[987]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 21 22:45:32 wombat9000 X[987]: (EE) Screen 0 deleted because of no matching config section.
Mar 22 20:27:54 wombat9000 X[956]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 22 20:27:54 wombat9000 X[956]: (EE) Screen 0 deleted because of no matching config section.
Mar 22 20:28:04 wombat9000 X[1459]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 22 20:28:04 wombat9000 X[1459]: (EE) Screen 0 deleted because of no matching config section.
Mar 22 20:28:11 wombat9000 X[1506]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 22 20:28:11 wombat9000 X[1506]: (EE) Screen 0 deleted because of no matching config section.
Mar 22 20:28:24 wombat9000 X[1554]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 22 20:28:24 wombat9000 X[1554]: (EE) Screen 0 deleted because of no matching config section.
Mar 22 20:31:44 wombat9000 X[992]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 22 20:31:44 wombat9000 X[992]: (EE) Screen 0 deleted because of no matching config section.
Mar 22 20:31:57 wombat9000 X[1461]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 22 20:31:57 wombat9000 X[1461]: (EE) Screen 0 deleted because of no matching config section.
Mar 22 20:33:06 wombat9000 X[2017]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 22 20:33:06 wombat9000 X[2017]: (EE) Screen 0 deleted because of no matching config section.
Mar 22 20:33:21 wombat9000 X[2074]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 22 20:33:21 wombat9000 X[2074]: (EE) Screen 0 deleted because of no matching config section.
Mar 22 20:33:37 wombat9000 X[2120]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 22 20:33:37 wombat9000 X[2120]: (EE) Screen 0 deleted because of no matching config section.
Mar 22 20:33:59 wombat9000 X[2167]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 22 20:33:59 wombat9000 X[2167]: (EE) Screen 0 deleted because of no matching config section.
Mar 24 13:08:14 wombat9000 X[25225]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 24 13:08:14 wombat9000 X[25225]: (EE) Screen 0 deleted because of no matching config section.
Mar 24 19:07:36 wombat9000 X[992]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 24 19:07:36 wombat9000 X[992]: (EE) Screen 0 deleted because of no matching config section.
Mar 24 22:17:13 wombat9000 X[6461]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 24 22:17:13 wombat9000 X[6461]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Mar 24 22:17:13 wombat9000 X[6461]: (EE) Screen 0 deleted because of no matching config section.
Mar 24 22:17:14 wombat9000 X[6461]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Mar 26 13:38:57 wombat9000 X[990]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 26 13:38:57 wombat9000 X[990]: (EE) Screen 0 deleted because of no matching config section.
Mar 29 21:03:31 wombat9000 X[1009]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Mar 29 21:03:32 wombat9000 X[1009]: (EE) Screen 0 deleted because of no matching config section.
Apr 01 23:06:31 wombat9000 X[10136]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 01 23:06:31 wombat9000 X[10136]: (EE) Screen 0 deleted because of no matching config section.
Apr 02 16:57:09 wombat9000 X[1018]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 02 16:57:09 wombat9000 X[1018]: (EE) Screen 0 deleted because of no matching config section.
Apr 05 19:09:02 wombat9000 X[20815]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 05 19:09:02 wombat9000 X[20815]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 05 19:09:02 wombat9000 X[20815]: (EE) Screen 0 deleted because of no matching config section.
Apr 05 19:09:03 wombat9000 X[20815]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 08 19:19:37 wombat9000 X[992]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 08 19:19:37 wombat9000 X[992]: (EE) Screen 0 deleted because of no matching config section.
Apr 08 21:35:59 wombat9000 X[12624]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 08 21:35:59 wombat9000 X[12624]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 08 21:36:00 wombat9000 X[12624]: (EE) Screen 0 deleted because of no matching config section.
Apr 08 21:36:00 wombat9000 X[12624]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 09 18:47:41 wombat9000 X[1010]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 09 18:47:42 wombat9000 X[1010]: (EE) Screen 0 deleted because of no matching config section.
Apr 11 00:42:10 wombat9000 X[20868]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 11 00:42:10 wombat9000 X[20868]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 11 00:42:10 wombat9000 X[20868]: (EE) Screen 0 deleted because of no matching config section.
Apr 11 00:42:10 wombat9000 X[20868]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 11 18:02:13 wombat9000 X[1009]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 11 18:02:14 wombat9000 X[1009]: (EE) Screen 0 deleted because of no matching config section.
Apr 11 20:36:38 wombat9000 X[1000]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 11 20:36:38 wombat9000 X[1000]: (EE) Screen 0 deleted because of no matching config section.
Apr 14 09:51:44 wombat9000 X[29872]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 14 09:51:44 wombat9000 X[29872]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 14 09:51:44 wombat9000 X[29872]: (EE) Screen 0 deleted because of no matching config section.
Apr 14 09:51:45 wombat9000 X[29872]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 14 15:14:39 wombat9000 X[1010]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 14 15:14:39 wombat9000 X[1010]: (EE) Screen 0 deleted because of no matching config section.
Apr 16 20:04:21 wombat9000 xserver-wrapper[23624]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 16 20:04:21 wombat9000 xserver-wrapper[23624]: (EE) Screen 0 deleted because of no matching config section.
Apr 16 20:04:22 wombat9000 xserver-wrapper[23624]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 16 20:04:22 wombat9000 xserver-wrapper[23624]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 00:50:56 wombat9000 xserver-wrapper[1059]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 18 00:50:56 wombat9000 xserver-wrapper[1059]: (EE) Screen 0 deleted because of no matching config section.
Apr 18 00:50:57 wombat9000 xserver-wrapper[1059]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 00:50:57 wombat9000 xserver-wrapper[1059]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 00:53:03 wombat9000 xserver-wrapper[1603]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 18 00:53:03 wombat9000 xserver-wrapper[1603]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 18 00:53:04 wombat9000 xserver-wrapper[1603]: (EE) Screen 0 deleted because of no matching config section.
Apr 18 00:53:04 wombat9000 xserver-wrapper[1603]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 00:53:04 wombat9000 xserver-wrapper[1603]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 00:53:04 wombat9000 xserver-wrapper[1603]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 18 00:53:47 wombat9000 xserver-wrapper[1066]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 18 00:53:47 wombat9000 xserver-wrapper[1066]: (EE) Screen 0 deleted because of no matching config section.
Apr 18 00:53:48 wombat9000 xserver-wrapper[1066]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 00:53:48 wombat9000 xserver-wrapper[1066]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 01:01:21 wombat9000 xserver-wrapper[1787]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 18 01:01:21 wombat9000 xserver-wrapper[1787]: (EE) Screen 0 deleted because of no matching config section.
Apr 18 01:01:22 wombat9000 xserver-wrapper[1787]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 01:01:22 wombat9000 xserver-wrapper[1787]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 01:03:12 wombat9000 xserver-wrapper[1067]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 18 01:03:12 wombat9000 xserver-wrapper[1067]: (EE) Screen 0 deleted because of no matching config section.
Apr 18 01:03:13 wombat9000 xserver-wrapper[1067]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 01:03:13 wombat9000 xserver-wrapper[1067]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 01:03:58 wombat9000 xserver-wrapper[1585]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 18 01:03:58 wombat9000 xserver-wrapper[1585]: (EE) Screen 0 deleted because of no matching config section.
Apr 18 01:03:58 wombat9000 xserver-wrapper[1585]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 01:03:58 wombat9000 xserver-wrapper[1585]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 01:05:56 wombat9000 X[987]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 18 01:05:56 wombat9000 X[987]: (EE) Screen 0 deleted because of no matching config section.
Apr 18 01:37:12 wombat9000 xserver-wrapper[19158]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 18 01:37:12 wombat9000 xserver-wrapper[19158]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 18 01:37:12 wombat9000 xserver-wrapper[19158]: (EE) Screen 0 deleted because of no matching config section.
Apr 18 01:37:13 wombat9000 xserver-wrapper[19158]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 01:37:13 wombat9000 xserver-wrapper[19158]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 01:37:13 wombat9000 xserver-wrapper[19158]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 18 01:39:04 wombat9000 xserver-wrapper[1063]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 18 01:39:04 wombat9000 xserver-wrapper[1063]: (EE) Screen 0 deleted because of no matching config section.
Apr 18 01:39:05 wombat9000 xserver-wrapper[1063]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 01:39:05 wombat9000 xserver-wrapper[1063]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 01:39:50 wombat9000 xserver-wrapper[1580]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 18 01:39:50 wombat9000 xserver-wrapper[1580]: (EE) Screen 0 deleted because of no matching config section.
Apr 18 01:39:50 wombat9000 xserver-wrapper[1580]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 01:39:51 wombat9000 xserver-wrapper[1580]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 18 01:41:53 wombat9000 X[957]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 18 01:41:53 wombat9000 X[957]: (EE) Screen 0 deleted because of no matching config section.
Apr 18 02:13:36 wombat9000 X[18127]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 18 02:13:36 wombat9000 X[18127]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 18 02:13:36 wombat9000 X[18127]: (EE) Screen 0 deleted because of no matching config section.
Apr 18 02:13:37 wombat9000 X[18127]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 18 02:15:27 wombat9000 X[991]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 18 02:15:27 wombat9000 X[991]: (EE) Screen 0 deleted because of no matching config section.
Apr 18 19:40:26 wombat9000 X[10289]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 18 19:40:26 wombat9000 X[10289]: (EE) Screen 0 deleted because of no matching config section.
Apr 18 19:43:49 wombat9000 X[988]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 18 19:43:49 wombat9000 X[988]: (EE) Screen 0 deleted because of no matching config section.
Apr 19 22:24:17 wombat9000 X[2906]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 19 22:24:17 wombat9000 X[2906]: (EE) Screen 0 deleted because of no matching config section.
Apr 20 13:00:09 wombat9000 X[1008]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 20 13:00:10 wombat9000 X[1008]: (EE) Screen 0 deleted because of no matching config section.
Apr 22 16:14:19 wombat9000 X[15587]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 22 16:14:19 wombat9000 X[15587]: (EE) Screen 0 deleted because of no matching config section.
Apr 23 13:17:22 wombat9000 X[1022]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 23 13:17:23 wombat9000 X[1022]: (EE) Screen 0 deleted because of no matching config section.
Apr 24 17:22:14 wombat9000 X[9758]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 24 17:22:14 wombat9000 X[9758]: (EE) Screen 0 deleted because of no matching config section.
Apr 25 16:44:14 wombat9000 X[1015]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 25 16:44:14 wombat9000 X[1015]: (EE) Screen 0 deleted because of no matching config section.
Apr 28 14:06:37 wombat9000 X[1015]: (EE) glamor0: GL error: GL_OUT_OF_MEMORY in glTexSubImage
Apr 28 17:46:07 wombat9000 X[31681]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 28 17:46:07 wombat9000 X[31681]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 28 17:46:07 wombat9000 X[31681]: (EE) Screen 0 deleted because of no matching config section.
Apr 28 17:46:08 wombat9000 X[31681]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 29 15:45:12 wombat9000 X[1022]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 29 15:45:12 wombat9000 X[1022]: (EE) Screen 0 deleted because of no matching config section.
Apr 29 17:18:50 wombat9000 xserver-wrapper[9045]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 29 17:18:50 wombat9000 xserver-wrapper[9045]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 29 17:18:50 wombat9000 xserver-wrapper[9045]: (EE) Screen 0 deleted because of no matching config section.
Apr 29 17:18:51 wombat9000 xserver-wrapper[9045]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 29 17:18:51 wombat9000 xserver-wrapper[9045]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 29 17:18:51 wombat9000 xserver-wrapper[9045]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 29 17:19:57 wombat9000 xserver-wrapper[1076]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 29 17:19:57 wombat9000 xserver-wrapper[1076]: (EE) Screen 0 deleted because of no matching config section.
Apr 29 17:19:57 wombat9000 xserver-wrapper[1076]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 29 17:19:57 wombat9000 xserver-wrapper[1076]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 29 17:41:00 wombat9000 xserver-wrapper[1851]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 29 17:41:00 wombat9000 xserver-wrapper[1851]: (EE) Screen 0 deleted because of no matching config section.
Apr 29 17:41:00 wombat9000 xserver-wrapper[1851]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 29 17:41:00 wombat9000 xserver-wrapper[1851]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 29 17:41:44 wombat9000 xserver-wrapper[1070]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 29 17:41:45 wombat9000 xserver-wrapper[1070]: (EE) Screen 0 deleted because of no matching config section.
Apr 29 17:41:45 wombat9000 xserver-wrapper[1070]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 29 17:41:45 wombat9000 xserver-wrapper[1070]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 29 17:42:14 wombat9000 xserver-wrapper[1070]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 29 17:42:14 wombat9000 xserver-wrapper[1070]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 29 17:48:14 wombat9000 xserver-wrapper[2315]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 29 17:48:14 wombat9000 xserver-wrapper[2315]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 29 17:48:14 wombat9000 xserver-wrapper[2315]: (EE) Screen 0 deleted because of no matching config section.
Apr 29 17:48:14 wombat9000 xserver-wrapper[2315]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 29 17:48:14 wombat9000 xserver-wrapper[2315]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 29 17:48:14 wombat9000 xserver-wrapper[2315]: (EE) dbus-core: error connecting to system bus: org.freedesktop.DBus.Error.NoReply (Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.)
Apr 29 17:48:53 wombat9000 xserver-wrapper[1082]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 29 17:48:54 wombat9000 xserver-wrapper[1082]: (EE) Screen 0 deleted because of no matching config section.
Apr 29 17:48:54 wombat9000 xserver-wrapper[1082]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 29 17:48:54 wombat9000 xserver-wrapper[1082]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 29 17:50:28 wombat9000 xserver-wrapper[1601]:         (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
Apr 29 17:50:28 wombat9000 xserver-wrapper[1601]: (EE) Screen 0 deleted because of no matching config section.
Apr 29 17:50:28 wombat9000 xserver-wrapper[1601]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
Apr 29 17:50:29 wombat9000 xserver-wrapper[1601]: (EE) libinput: Logitech USB Trackball: Failed to set scroll to twofinger
```
**Notify maintainers**

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.1619.ab3adfe1c76 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(amy): `"nixpkgs-18.09.1676.7e88992a8c7"`
 - channels(root): `"nixos-20.03.1619.ab3adfe1c76"`
 - nixpkgs: `/home/amy/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: haskellPackages.xmonad
# a list of nixos modules affected by the problem
module: haskellPackages.xmonad
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86338
