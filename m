From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch --upgrade goes to tty1
Date: Tue, 01 May 2018 08:16:19 +0000
Message-ID: <39791.c385622642@nixpkgs.nixlore.dev>
In-Reply-To: <39791@nixpkgs.nixlore.dev>
References: <39791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39791#issuecomment-385622642
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann 
I want time, currency etcetera in Dutch, and language in English.

Yes, I'm using X.
This part of the journal seems relevant:
```
May 01 05:27:08 thinknix systemd[1]: Stopping Load/Save Random Seed...
May 01 05:27:08 thinknix systemd[1]: Unmounting /run/wrappers...
May 01 05:27:08 thinknix systemd[1]: Unmounting POSIX Message Queue File System...
May 01 05:27:08 thinknix systemd[1]: Closed /dev/initctl Compatibility Named Pipe.
May 01 05:27:08 thinknix wpa_supplicant[1149]: nl80211: deinit ifname=wlp3s0 disabled_11b_rates=0
May 01 05:27:08 thinknix systemd[1]: Stopping Network Time Synchronization...
May 01 05:27:08 thinknix systemd[1]: Stopping X11 Server...
May 01 05:27:08 thinknix wpa_supplicant[1149]: wlp3s0: CTRL-EVENT-TERMINATING
May 01 05:27:08 thinknix compton[1202]: [ 441236.66 ] error    9 BadDrawable  request  139 minor    4 XIO:  fatal IO error 11 (Resource temporarily unavailable) on X server ":0.0"
May 01 05:27:08 thinknix compton[1202]:       after 31507302 requests (31507302 known processed) with 0 events remaining.
May 01 05:27:08 thinknix systemd[1]: Stopping Load/Save Screen Backlight Brightness of backlight:acpi_video0...
May 01 05:27:09 thinknix unclutter[1200]: XIO:  fatal IO error 11 (Resource temporarily unavailable) on X server ":0.0"
May 01 05:27:09 thinknix unclutter[1200]:       after 11168 requests (11167 known processed) with 0 events remaining.
May 01 05:27:09 thinknix display-manager[912]: slim: unexpected signal 15
May 01 05:27:09 thinknix display-manager[912]: slim: connection to X server lost.
May 01 05:27:09 thinknix umount[31279]: umount: /run/user/1000: target is busy.
May 01 05:27:08 thinknix systemd[1137]: unclutter-xfixes.service: Main process exited, code=exited, status=1/FAILURE
May 01 05:27:09 thinknix dunst[1201]: XIO:  fatal IO error 11 (Resource temporarily unavailable) on X server ":0.0"
May 01 05:27:09 thinknix dunst[1201]:       after 1172 requests (1172 known processed) with 0 events remaining.
May 01 05:27:09 thinknix compton[1202]: serial 29875810: "BadDrawable (invalid Pixmap or Window parameter)"
May 01 05:27:09 thinknix compton[1202]: [ 441236.66 ] error  143 BadPicture   request  139 minor    8 serial 29875811: "RenderBadPicture (invalid Picture parameter)"
May 01 05:27:09 thinknix compton[1202]: [ 441236.67 ] error  143 BadPicture   request  139 minor    7 serial 29875925: "RenderBadPicture (invalid Picture parameter)"
May 01 05:27:09 thinknix compton[1202]: [ 441236.67 ] error    4 BadPixmap    request   54 minor    0 serial 29875926: "BadPixmap (invalid Pixmap parameter)"
May 01 05:27:09 thinknix compton[1202]: [ 468872.85 ] error    9 BadDrawable  request  139 minor    4 serial 31440841: "BadDrawable (invalid Pixmap or Window parameter)"
May 01 05:27:09 thinknix compton[1202]: [ 468872.85 ] error  143 BadPicture   request  139 minor    8 serial 31440842: "RenderBadPicture (invalid Picture parameter)"
May 01 05:27:09 thinknix compton[1202]: [ 468872.85 ] error  143 BadPicture   request  139 minor    7 serial 31440938: "RenderBadPicture (invalid Picture parameter)"
May 01 05:27:09 thinknix compton[1202]: [ 468872.85 ] error    4 BadPixmap    request   54 minor    0 serial 31440939: "BadPixmap (invalid Pixmap parameter)"
May 01 05:27:09 thinknix sshd[921]: Received signal 15; terminating.
May 01 05:27:09 thinknix systemd[1]: Unmounting Kernel Debug File System...
May 01 05:27:09 thinknix systemd[1]: Stopped Load Kernel Modules.
May 01 05:27:09 thinknix systemd[1137]: unclutter-xfixes.service: Failed with result 'exit-code'.
May 01 05:27:09 thinknix systemd[1]: Stopping Update UTMP about System Boot/Shutdown...
May 01 05:27:09 thinknix systemd[1]: Stopping SSH Daemon...
May 01 05:27:09 thinknix systemd[1]: Stopping Authorization Manager...
May 01 05:27:09 thinknix systemd[1137]: compton.service: Main process exited, code=exited, status=1/FAILURE
May 01 05:27:09 thinknix systemd[1137]: compton.service: Failed with result 'exit-code'.
May 01 05:27:09 thinknix systemd[1137]: dunst.service: Main process exited, code=exited, status=1/FAILURE
May 01 05:27:09 thinknix systemd[1137]: dunst.service: Failed with result 'exit-code'.
May 01 05:27:09 thinknix systemd[1]: Stopped S.M.A.R.T. Daemon.
May 01 05:27:09 thinknix systemd[1]: Stopped Thinkfan.
May 01 05:27:09 thinknix xsession[1144]: Exiting due to signal.
May 01 05:27:09 thinknix systemd[1]: Stopped SSH Daemon.
May 01 05:27:09 thinknix systemd[1]: Stopped Getty on tty1.
May 01 05:27:09 thinknix systemd[1]: Stopped CUPS Scheduler.
May 01 05:27:09 thinknix systemd[1]: Stopped WPA supplicant.
May 01 05:27:09 thinknix ..udiskie-wrapp[1203]: .udiskie-wrapped: Fatal IO error 11 (Resource temporarily unavailable) on X server :0.0.
May 01 05:27:09 thinknix xsession[1144]: 05:27:09 WARNING: The X11 connection broke: I/O error (code 1)
May 01 05:27:09 thinknix xsession[1144]: XIO:  fatal IO error 0 (Success) on X server ":0.0"
May 01 05:27:09 thinknix xsession[1144]:       after 448401 requests (448401 known processed) with 0 events remaining.
May 01 05:27:09 thinknix systemd[1]: Stopped Udisks2 service.
May 01 05:27:09 thinknix systemd[1]: Stopped Authorization Manager.
May 01 05:27:09 thinknix systemd[1137]: udiskie.service: Main process exited, code=exited, status=1/FAILURE
May 01 05:27:09 thinknix systemd[1137]: udiskie.service: Failed with result 'exit-code'.
May 01 05:27:09 thinknix systemd[1]: Stopped udev Kernel Device Manager.
May 01 05:27:09 thinknix .termite-wrappe[22580]: termite: Fatal IO error 11 (Resource temporarily unavailable) on X server :0.0.
May 01 05:27:09 thinknix systemd[1]: Stopped Network Time Synchronization.
May 01 05:27:09 thinknix python3[1199]: .clipster-wrapped: Fatal IO error 11 (Resource temporarily unavailable) on X server :0.0.
May 01 05:27:09 thinknix xsession[1144]: [libi3] libi3/font.c Using Pango font FontAwesome 8,Terminus, size 8
May 01 05:27:09 thinknix systemd[1]: run-user-1000.mount: Mount process exited, code=exited status=32
```
