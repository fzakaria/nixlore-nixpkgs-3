From: "evelant" <evelant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdgpu-pro no longer works on unstable
Date: Mon, 08 Jan 2018 17:06:25 +0000
Message-ID: <33619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33619
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
With my latest nixos-rebuild switch --upgrade amdgpu-pro no longer works. Display manager starts and I can login but plasma fails to start and boots me back to the display manager.

### Steps to reproduce
Use amdgpu-pro on latest unstable, attempt to log in to plasma.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.73, NixOS, 18.03pre124015.f59a0f7f1a6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.12pre5810_5d5b931f`
 - channels(imagio): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

Some output from journalctl -r

<pre>
Jan 08 11:59:43 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x15fee440
Jan 08 11:59:43 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x15fee440
Jan 08 11:59:43 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x15fee440
Jan 08 11:59:43 nixos X[1883]: (II) AIGLX: Suspending AIGLX clients for VT switch
Jan 08 11:59:42 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1791 < target_msc 1792
Jan 08 11:59:42 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1782 < target_msc 1783
Jan 08 11:59:41 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1752 < target_msc 1753
Jan 08 11:59:41 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1722 < target_msc 1723
Jan 08 11:59:41 nixos sddm-greeter[1897]: Time engine Clock skew signaled
Jan 08 11:59:41 nixos systemd-timesyncd[628]: Synchronized to time server 171.66.97.126:123 (2.nixos.pool.ntp.org).
Jan 08 11:59:40 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1692 < target_msc 1693
Jan 08 11:59:40 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1669 < target_msc 1670
Jan 08 11:59:40 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1668 < target_msc 1669
Jan 08 11:59:40 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1665 < target_msc 1666
Jan 08 11:59:40 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1664 < target_msc 1665
Jan 08 11:59:40 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1663 < target_msc 1664
Jan 08 11:59:40 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1662 < target_msc 1663
Jan 08 11:59:40 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1661 < target_msc 1662
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1660 < target_msc 1661
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1658 < target_msc 1659
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1657 < target_msc 1658
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1656 < target_msc 1657
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1652 < target_msc 1653
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1651 < target_msc 1652
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1650 < target_msc 1651
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1649 < target_msc 1650
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1648 < target_msc 1649
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1646 < target_msc 1647
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1645 < target_msc 1646
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1643 < target_msc 1644
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1642 < target_msc 1643
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1641 < target_msc 1642
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1640 < target_msc 1641
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1638 < target_msc 1639
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1637 < target_msc 1638
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1636 < target_msc 1637
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1635 < target_msc 1636
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1634 < target_msc 1635
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1633 < target_msc 1634
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1632 < target_msc 1633
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1630 < target_msc 1631
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1629 < target_msc 1630
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1628 < target_msc 1629
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1627 < target_msc 1628
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1626 < target_msc 1627
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1625 < target_msc 1626
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1612 < target_msc 1613
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1608 < target_msc 1609
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1607 < target_msc 1608
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1605 < target_msc 1606
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1604 < target_msc 1605
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1603 < target_msc 1604
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1602 < target_msc 1603
Jan 08 11:59:39 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1601 < target_msc 1602
Jan 08 11:59:38 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1599 < target_msc 1600
Jan 08 11:59:38 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1598 < target_msc 1599
Jan 08 11:59:38 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1596 < target_msc 1597
Jan 08 11:59:38 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1594 < target_msc 1595
Jan 08 11:59:38 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1593 < target_msc 1594
Jan 08 11:59:38 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1592 < target_msc 1593
Jan 08 11:59:38 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1572 < target_msc 1573
Jan 08 11:59:38 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1542 < target_msc 1543
Jan 08 11:59:37 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1512 < target_msc 1513
Jan 08 11:59:37 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1482 < target_msc 1483
Jan 08 11:59:36 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1452 < target_msc 1453
Jan 08 11:59:36 nixos systemd[1]: Removed slice User Slice of imagio.
Jan 08 11:59:36 nixos systemd[1]: Stopped User Manager for UID 1000.
Jan 08 11:59:36 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1422 < target_msc 1423
Jan 08 11:59:35 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1392 < target_msc 1393
Jan 08 11:59:35 nixos systemd[1]: Stopping User Manager for UID 1000...
Jan 08 11:59:35 nixos systemd-logind[901]: Removed session 2.
Jan 08 11:59:35 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1362 < target_msc 1363
Jan 08 11:59:34 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1305 < target_msc 1306
Jan 08 11:59:33 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1256 < target_msc 1257
Jan 08 11:59:33 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1253 < target_msc 1254
Jan 08 11:59:33 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1250 < target_msc 1251
Jan 08 11:59:33 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1249 < target_msc 1250
Jan 08 11:59:33 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1248 < target_msc 1249
Jan 08 11:59:33 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1247 < target_msc 1248
Jan 08 11:59:33 nixos X[1883]: (WW) AMDGPU(0): amdgpu_dri2_flip_event_handler: Pageflip completion event has impossible msc 1246 < target_msc 1247
Jan 08 11:59:33 nixos systemd-journald[517]: Suppressed 1261 messages from /system.slice/display-manager.service
Jan 08 11:59:33 nixos sddm-greeter[1897]: Message received from daemon: HostName
Jan 08 11:59:33 nixos sddm-greeter[1897]: Message received from daemon: Capabilities
Jan 08 11:59:33 nixos sddm-greeter[1897]: Adding view for "HDMI-A-0" QRect(0,0 3840x2160)
Jan 08 11:59:32 nixos sddm-greeter[1897]: QObject::installEventFilter(): Cannot filter events for objects in a different thread.
Jan 08 11:59:32 nixos sddm-greeter[1897]: QObject: Cannot create children for a parent that is in a different thread.
                                          (Parent is SDDM::GreeterApp(0x7ffe9715a450), parent's thread is QThread(0x1ca5100), current thread is QThread(0x1df3630)
Jan 08 11:59:32 nixos dbus[902]: [system] Rejected send message, 3 matched rules; type="method_call", sender=":1.66" (uid=1000 pid=1891 comm="/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulsea") interface="org.bluez.Manag>
Jan 08 11:59:32 nixos dbus[902]: [system] Rejected send message, 3 matched rules; type="method_call", sender=":1.66" (uid=1000 pid=1891 comm="/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulsea") interface="org.freedesktop>
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Supervising 8 threads of 1 processes of 1 users.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Successfully made thread 1913 of process 1891 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Supervising 7 threads of 1 processes of 1 users.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Supervising 7 threads of 1 processes of 1 users.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Successfully made thread 1912 of process 1891 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Supervising 6 threads of 1 processes of 1 users.
Jan 08 11:59:32 nixos sddm-greeter[1897]: QObject: Cannot create children for a parent that is in a different thread.
                                          (Parent is SDDM::GreeterApp(0x7ffe9715a450), parent's thread is QThread(0x1ca5100), current thread is QThread(0x1df3630)
Jan 08 11:59:32 nixos sddm-greeter[1897]: QObject::installEventFilter(): Cannot filter events for objects in a different thread.
Jan 08 11:59:32 nixos sddm-greeter[1897]: QObject: Cannot create children for a parent that is in a different thread.
                                          (Parent is SDDM::GreeterApp(0x7ffe9715a450), parent's thread is QThread(0x1ca5100), current thread is QThread(0x1df3630)
Jan 08 11:59:32 nixos sddm-greeter[1897]: QObject: Cannot create children for a parent that is in a different thread.
                                          (Parent is SDDM::GreeterApp(0x7ffe9715a450), parent's thread is QThread(0x1ca5100), current thread is QThread(0x1df3630)
Jan 08 11:59:32 nixos sddm-greeter[1897]: QObject: Cannot create children for a parent that is in a different thread.
                                          (Parent is SDDM::GreeterApp(0x7ffe9715a450), parent's thread is QThread(0x1ca5100), current thread is QThread(0x1df3630)
Jan 08 11:59:32 nixos sddm-greeter[1897]: QObject: Cannot create children for a parent that is in a different thread.
                                          (Parent is SDDM::GreeterApp(0x7ffe9715a450), parent's thread is QThread(0x1ca5100), current thread is QThread(0x1df3630)
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Supervising 6 threads of 1 processes of 1 users.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Successfully made thread 1905 of process 1891 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Supervising 5 threads of 1 processes of 1 users.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Supervising 5 threads of 1 processes of 1 users.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Successfully made thread 1904 of process 1891 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Supervising 4 threads of 1 processes of 1 users.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Supervising 4 threads of 1 processes of 1 users.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Successfully made thread 1903 of process 1891 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Supervising 3 threads of 1 processes of 1 users.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Supervising 3 threads of 1 processes of 1 users.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Successfully made thread 1902 of process 1891 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Supervising 2 threads of 1 processes of 1 users.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Supervising 2 threads of 1 processes of 1 users.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Successfully made thread 1901 of process 1891 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Supervising 1 threads of 1 processes of 1 users.
Jan 08 11:59:32 nixos sddm-greeter[1897]: Loading file:///run/current-system/sw/share/sddm/themes/breeze/Main.qml...
Jan 08 11:59:32 nixos sddm[958]: Message received from greeter: Connect
Jan 08 11:59:32 nixos sddm-greeter[1897]: Connected to the daemon.
Jan 08 11:59:32 nixos sddm-greeter[1897]: inotify_add_watch("/usr/share/wayland-sessions") failed: "No such file or directory"
Jan 08 11:59:32 nixos sddm-greeter[1897]: Reading from "/nix/store/h79fl5njrbd8fm0saxfs83zn9g96li07-desktops/xterm.desktop"
Jan 08 11:59:32 nixos sddm-greeter[1897]: Reading from "/nix/store/h79fl5njrbd8fm0saxfs83zn9g96li07-desktops/plasma5.desktop"
Jan 08 11:59:32 nixos sddm-greeter[1897]: Loading theme configuration from "/run/current-system/sw/share/sddm/themes/breeze/theme.conf"
Jan 08 11:59:32 nixos sddm-greeter[1897]: High-DPI autoscaling not Enabled
Jan 08 11:59:32 nixos sddm[958]: Greeter session started successfully
Jan 08 11:59:32 nixos systemd[1]: Started User Manager for UID 175.
Jan 08 11:59:32 nixos systemd[1892]: Startup finished in 15ms.
Jan 08 11:59:32 nixos systemd[1892]: Reached target Default.
Jan 08 11:59:32 nixos systemd[1892]: Reached target Basic System.
Jan 08 11:59:32 nixos systemd[1892]: Reached target Paths.
Jan 08 11:59:32 nixos systemd[1892]: Reached target Sockets.
Jan 08 11:59:32 nixos systemd[1892]: Listening on Sound System.
Jan 08 11:59:32 nixos systemd[1892]: Reached target Timers.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Supervising 1 threads of 1 processes of 1 users.
Jan 08 11:59:32 nixos rtkit-daemon[1427]: Successfully made thread 1891 of process 1891 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' high priority at nice level -11.
Jan 08 11:59:32 nixos systemd-logind[901]: New session c2 of user sddm.
Jan 08 11:59:32 nixos systemd[1]: Started Session c2 of user sddm.
Jan 08 11:59:32 nixos systemd[1892]: pam_unix(systemd-user:session): session opened for user sddm by (uid=0)
Jan 08 11:59:32 nixos systemd[1]: Starting User Manager for UID 175...
Jan 08 11:59:32 nixos systemd[1]: Created slice User Slice of sddm.
Jan 08 11:59:32 nixos sddm-helper[1889]: [PAM] returning.
Jan 08 11:59:32 nixos sddm-helper[1889]: [PAM] Authenticating...
Jan 08 11:59:32 nixos sddm-helper[1889]: [PAM] Starting...
Jan 08 11:59:32 nixos sddm[958]: QProcess: Destroyed while process ("/nix/store/kfjrp8axfnhf6q2ys2g282534618isd1-sddm-0.17.0/libexec/sddm-helper") is still running.
Jan 08 11:59:32 nixos sddm[958]: Adding cookie to "/var/run/sddm/{fd8e1b48-2fe0-42b2-ad5d-ed33cf97c050}"
Jan 08 11:59:32 nixos sddm[958]: Greeter starting...
Jan 08 11:59:32 nixos sddm[958]: Loading theme configuration from "/run/current-system/sw/share/sddm/themes/breeze/theme.conf"
Jan 08 11:59:32 nixos sddm[958]: Socket server started.
Jan 08 11:59:32 nixos sddm[958]: Socket server starting...
Jan 08 11:59:32 nixos sddm[958]: Display server started.
Jan 08 11:59:32 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x15fee440
Jan 08 11:59:32 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x15fee440
Jan 08 11:59:32 nixos sddm[958]: Running display setup script  "/nix/store/ij9hncm8jz3g5wb4zac0h311gh36j2rn-Xsetup"
Jan 08 11:59:32 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x15fee440
Jan 08 11:59:32 nixos sddm[958]: Could not setup default cursor
Jan 08 11:59:32 nixos sddm[958]: Setting default cursor
Jan 08 11:59:32 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x15fee440
Jan 08 11:59:32 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x15fee440
Jan 08 11:59:32 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x15fee440
Jan 08 11:59:32 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x15fee440
Jan 08 11:59:32 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x15fee440
Jan 08 11:59:32 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x15fee440
Jan 08 11:59:32 nixos sddm-helper[1376]: [PAM] Ended.
Jan 08 11:59:32 nixos sddm[958]: Running: /nix/store/nmg0wczdw19i8pk7dd5cicpxq8caqv5l-xserver-wrapper -nolisten tcp -auth /var/run/sddm/{fd8e1b48-2fe0-42b2-ad5d-ed33cf97c050} -background none -noreset -displayfd 19 -seat >
Jan 08 11:59:32 nixos sddm[958]: Display server starting...
Jan 08 11:59:32 nixos sddm[958]: Loading theme configuration from ""
Jan 08 11:59:32 nixos sddm[958]: Adding new display on vt 7 ...
Jan 08 11:59:32 nixos sddm[958]: Removing display ":0" ...
Jan 08 11:59:32 nixos sddm[958]: Socket server stopped.
Jan 08 11:59:32 nixos sddm[958]: Socket server stopping...
Jan 08 11:59:32 nixos sddm-helper[1376]: [PAM] Closing session
Jan 08 11:59:32 nixos sddm[958]: Running display stop script  "/nix/store/lpjgcdwa4hfki2r3vimvycljdyp355ds-Xstop"
Jan 08 11:59:32 nixos sddm[958]: Display server stopped.
Jan 08 11:59:32 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x15fee440
Jan 08 11:59:32 nixos kernel: [drm] [Mode]        [HDMIA][ConnIdx:3] {3840x2160, 4400x2250@594000Khz}^
Jan 08 11:59:32 nixos kernel: [drm] dce_get_required_clocks_state: clocks unsupported
Jan 08 11:59:32 nixos kernel: [drm]         link: 3
Jan 08 11:59:32 nixos kernel: [drm]         sink name: SAMSUNG, serial: 16777217
Jan 08 11:59:32 nixos kernel: [drm]         pix_clk_khz: 594000, h_total: 4400, v_total: 2250
Jan 08 11:59:32 nixos kernel: [drm] core_stream 0xe3362000: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160;
Jan 08 11:59:32 nixos kernel: [drm] core_target 0x15fee440: stream_count=1
Jan 08 11:59:32 nixos kernel: [drm] dc_commit_targets: 1 targets
Jan 08 11:59:32 nixos kernel: [drm] Atomic commit: SET crtc id 0: [ffff957d224fc000]
Jan 08 11:59:31 nixos kernel: [drm] dc_commit_targets: 0 targets
Jan 08 11:59:31 nixos kernel: [drm] Atomic commit: RESET. crtc id 0:[ffff957d224fc000]
Jan 08 11:59:31 nixos kernel: ksmserver[1501]: segfault at 2fb2ab0 ip 00007f202720f478 sp 00007ffcca3ec650 error 4 in libQt5Core.so.5.9.3[7f2027097000+490000]
Jan 08 11:59:31 nixos kernel: show_signal_msg: 63 callbacks suppressed
Jan 08 11:59:31 nixos polkitd[1063]: Unregistered Authentication Agent for unix-session:2 (system bus name :1.45, object path /org/kde/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8) (disconnected from bus)
Jan 08 11:59:31 nixos bluetoothd[841]: Endpoint unregistered: sender=:1.41 path=/MediaEndpoint/A2DPSink
Jan 08 11:59:31 nixos bluetoothd[841]: Endpoint unregistered: sender=:1.41 path=/MediaEndpoint/A2DPSource
Jan 08 11:59:31 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:31 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:31 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:31 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:31 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:31 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:31 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:31 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:31 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:30 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:30 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:30 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:30 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:30 nixos dbus[902]: [system] Successfully activated service 'org.kde.powerdevil.backlighthelper'
Jan 08 11:59:30 nixos org.kde.powerdevil.backlighthelper[1600]: QDBusArgument: read from a write-only object
Jan 08 11:59:30 nixos org.kde.powerdevil.backlighthelper[1600]: QDBusArgument: read from a write-only object
Jan 08 11:59:30 nixos org.kde.powerdevil.backlighthelper[1600]: QDBusArgument: read from a write-only object
Jan 08 11:59:30 nixos org.kde.powerdevil.backlighthelper[902]: powerdevil: no kernel backlight interface found
Jan 08 11:59:30 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:30 nixos dbus[902]: [system] Activating service name='org.kde.powerdevil.backlighthelper' (using servicehelper)
Jan 08 11:59:30 nixos dbus[902]: [system] Successfully activated service 'org.kde.powerdevil.discretegpuhelper'
Jan 08 11:59:30 nixos org.kde.powerdevil.discretegpuhelper[1595]: QDBusArgument: read from a write-only object
Jan 08 11:59:30 nixos org.kde.powerdevil.discretegpuhelper[1595]: QDBusArgument: read from a write-only object
Jan 08 11:59:30 nixos org.kde.powerdevil.discretegpuhelper[1595]: QDBusArgument: read from a write-only object
Jan 08 11:59:30 nixos dbus[902]: [system] Activating service name='org.kde.powerdevil.discretegpuhelper' (using servicehelper)
Jan 08 11:59:30 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:30 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:30 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:30 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:30 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:29 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:29 nixos polkitd[1063]: Registered Authentication Agent for unix-session:2 (system bus name :1.45 [/nix/store/c2zzdj798njjjkjlfsd3gl0rliz4j4fa-polkit-kde-agent-1-5.11.4/lib/libexec/polkit-kde-authentication-a>
Jan 08 11:59:29 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:29 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:29 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:29 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:29 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         Primary: true
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         Connection: 0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         MODE: 94
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         CRTC: 79
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         m_crtc XRandRCrtc(0x1255830)
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         m_connected: 0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr: XRandROutput 88 update
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr: Output 85 : connected = false , enabled = false
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         Primary: false
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         Connection: 1
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         MODE: 0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         CRTC: 0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         m_crtc QObject(0x0)
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         m_connected: 1
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr: XRandROutput 85 update
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Subpixel Order:  0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Connection:  "Connected"
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Mode:  94
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         CRTC:  79
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Output:  88
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper: RRotify_OutputChange
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Subpixel Order:  0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Connection:  "Disconnected"
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Mode:  0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         CRTC:  0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Output:  85
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper: RRotify_OutputChange
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         SizeMM:  1016 571
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Size:  3840 2160
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Size ID: 0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Root: 362
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Window: 35651588
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper: RRScreenChangeNotify
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Subpixel Order:  0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Connection:  "Connected"
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Mode:  94
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         CRTC:  79
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Output:  88
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper: RRotify_OutputChange
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Subpixel Order:  0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Connection:  "Disconnected"
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Mode:  0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         CRTC:  0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Output:  85
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper: RRotify_OutputChange
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Geometry:  0 0 3840 2160
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Mode:  94
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         CRTC:  79
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper: RRNotify_CrtcChange
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         SizeMM:  1016 571
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Size:  3840 2160
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Size ID: 0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Root: 362
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Window: 35651588
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper: RRScreenChangeNotify
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Geometry:  0 0 3840 2160
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Rotation:  "Rotate_0"
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         Mode:  94
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper:         CRTC:  79
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper: RRNotify_CrtcChange
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr: XRandR::setConfig done!
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         New primary: 88
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr: RRSetOutputPrimary
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         Primary: true
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         Connection: 0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         MODE: 94
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         CRTC: 79
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         m_crtc XRandRCrtc(0x1255830)
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         m_connected: 0
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr: XRandROutput 88 update
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         Result:  0
Jan 08 11:59:29 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0xef084da0
Jan 08 11:59:29 nixos kernel: [drm] [Mode]        [HDMIA][ConnIdx:3] {3840x2160, 4400x2250@297000Khz}^
Jan 08 11:59:29 nixos kernel: [drm]         link: 3
Jan 08 11:59:29 nixos kernel: [drm]         sink name: SAMSUNG, serial: 16777217
Jan 08 11:59:29 nixos kernel: [drm]         pix_clk_khz: 297000, h_total: 4400, v_total: 2250
Jan 08 11:59:29 nixos kernel: [drm] core_stream 0x15718400: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160;
Jan 08 11:59:29 nixos kernel: [drm] core_target 0xef084da0: stream_count=1
Jan 08 11:59:29 nixos kernel: [drm] dc_commit_targets: 1 targets
Jan 08 11:59:29 nixos kernel: [drm] Atomic commit: SET crtc id 0: [ffff957d224fc000]
Jan 08 11:59:29 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x1a69e700
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         Rotation: 1
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         Mode: 94 KScreen::Mode(Id: "94" , Size: QSize(3840, 2160) @ 30 )
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         Pos: QPoint(0,0)
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         CRTC: 79
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         Output: 88 ( "HDMI-A-0" )
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr: RRSetCrtcConfig (change output)
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         Enable outputs: false
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:                  (88)
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         Change outputs: true
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         Disable outputs: false
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         Change Screen Size: false
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:                 New: 88
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:                 Old: 85
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr:         Primary Output: true
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr: Actions to perform:
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr: Needed CRTCs:  1
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr: Requested screen size is QSize(3840, 2160)
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr: XRandR::setConfig
Jan 08 11:59:29 nixos xsession[1384]: ksmserver: Starting autostart service  "/run/current-system/sw/etc/xdg/autostart/xembedsniproxy.desktop"
Jan 08 11:59:29 nixos xsession[1384]: kscreen.kded: doApplyConfig()
Jan 08 11:59:29 nixos xsession[1384]: kscreen.kded:         Found:  "94"   QSize(3840, 2160) @ 30
Jan 08 11:59:29 nixos xsession[1384]: kscreen.kded: Finding a mode for QSize(3840, 2160) @ 30
Jan 08 11:59:29 nixos xsession[1384]: kscreen.kded: Applying known config "32d43e64d5c724e6194a72257b4e1e41"
Jan 08 11:59:29 nixos xsession[1384]: kscreen.kded: Applying config
Jan 08 11:59:29 nixos xsession[1384]: kscreen.kded: "The name org.kde.Solid.PowerManagement was not provided by any .service files"
Jan 08 11:59:29 nixos xsession[1384]: kscreen.kded: PowerDevil SuspendSession action not available!
Jan 08 11:59:29 nixos xsession[1384]: ksmserver: Starting autostart service  "/run/current-system/sw/etc/xdg/autostart/polkit-kde-authentication-agent-1.desktop"
Jan 08 11:59:29 nixos xsession[1384]: ksmserver: Starting autostart service  "/run/current-system/sw/etc/xdg/autostart/pam_kwallet_init.desktop"
Jan 08 11:59:29 nixos xsession[1384]: kscreen.kded: Config KScreen::Config(0x204c900) is ready
Jan 08 11:59:29 nixos xsession[1384]: ksmserver: Starting autostart service  "/run/current-system/sw/etc/xdg/autostart/org.kde.plasmashell.desktop"
Jan 08 11:59:29 nixos xsession[1384]: ksmserver: Starting autostart service  "/run/current-system/sw/etc/xdg/autostart/krunner.desktop"
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper: Event Error:  147
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper: Event Base:  89
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xcb.helper: Detected XRandR 1.5
Jan 08 11:59:29 nixos org.kde.KScreen[1400]: kscreen.xrandr: Connected output 88 to CRTC 79
Jan 08 11:59:29 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x1a69e700
Jan 08 11:59:29 nixos xsession[1384]: ksmserver: KSMServer::restoreSession  "saved at previous logout"
Jan 08 11:59:29 nixos xsession[1384]: ksmserver: KSMServer: SetAProc_loc: conn  1 , prot= unix , file= /tmp/.ICE-unix/1501
Jan 08 11:59:29 nixos xsession[1384]: ksmserver: KSMServer: SetAProc_loc: conn  0 , prot= local , file= @/tmp/.ICE-unix/1501
Jan 08 11:59:29 nixos xsession[1384]: ksmserver: "/run/user/1000/KSMserver"
Jan 08 11:59:29 nixos xsession[1384]: Configuring Lock Action
Jan 08 11:59:29 nixos xsession[1384]: Qt: Session management error: networkIdsList argument is NULL
Jan 08 11:59:29 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x1a69e700
Jan 08 11:59:29 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x1a69e700
Jan 08 11:59:29 nixos xsession[1384]: kf5.kcoreaddons.kaboutdata: Could not initialize the equivalent properties of Q*Application: no instance (yet) existing.
Jan 08 11:59:29 nixos xsession[1384]: "Missing \"Version=5\", file '/run/current-system/sw/share/kconf_update/okular.upd' will be skipped."
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 Checking update-file '/run/current-system/sw/share/kconf_update/okular.upd' for new updates
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 Checking update-file '/run/current-system/sw/share/kconf_update/kscreenlocker.upd' for new updates
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 krunnerplugins.upd:3:'Script=krunnerplugins': Script 'krunnerplugins' not found
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 krunnerplugins.upd: Found new update '5.9KRunnerPlugins'
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 Checking update-file '/run/current-system/sw/share/kconf_update/krunnerplugins.upd' for new updates
Jan 08 11:59:29 nixos xsession[1384]: "Missing \"Version=5\", file '/run/current-system/sw/share/kconf_update/krdb_libpathwipe.upd' will be skipped."
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 Checking update-file '/run/current-system/sw/share/kconf_update/krdb_libpathwipe.upd' for new updates
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 kde4breeze.upd:3:'Script=kde4breeze': Script 'kde4breeze' not found
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 kde4breeze.upd: Found new update '5.0KDE4Breeze_2'
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 Checking update-file '/run/current-system/sw/share/kconf_update/kde4breeze.upd' for new updates
Jan 08 11:59:29 nixos xsession[1384]: "Missing \"Version=5\", file '/run/current-system/sw/share/kconf_update/kcalcrc.upd' will be skipped."
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 Checking update-file '/run/current-system/sw/share/kconf_update/kcalcrc.upd' for new updates
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 gtkbreeze5.5.upd:3:'Script=gtkbreeze5.5': Script 'gtkbreeze5.5' not found
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 gtkbreeze5.5.upd: Found new update 'GTKBreeze5.5'
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 Checking update-file '/run/current-system/sw/share/kconf_update/gtkbreeze5.5.upd' for new updates
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 Checking update-file '/run/current-system/sw/share/kconf_update/fonts_kate.upd' for new updates
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 Checking update-file '/run/current-system/sw/share/kconf_update/fonts_global_toolbar.upd' for new updates
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 Checking update-file '/run/current-system/sw/share/kconf_update/fonts_global.upd' for new updates
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 Checking update-file '/run/current-system/sw/share/kconf_update/fonts_akregator.upd' for new updates
Jan 08 11:59:29 nixos xsession[1384]: 2018-01-08T11:59:29 Checking update-file '/run/current-system/sw/share/kconf_update/disable_kmix.upd' for new updates
Jan 08 11:59:28 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x1a69e700
Jan 08 11:59:28 nixos xsession[1384]: org.kde.kcoreaddons: Expected JSON property "X-KDE-OnlyShowOnQtPlatforms" to be a string list. Treating it as a list with a single entry: "xcb;"
Jan 08 11:59:28 nixos xsession[1384]: Initializing  "kcm_input" :  "kcminit_mouse"
Jan 08 11:59:28 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x1a69e700
Jan 08 11:59:28 nixos xsession[1384]: Initializing  "kcm_style" :  "kcminit_style"
Jan 08 11:59:28 nixos xsession[1384]: Initializing  "kcm_kgamma" :  "kcminit_kgamma"
Jan 08 11:59:28 nixos xsession[1384]: kcm_touchpad: Using X11 backend
Jan 08 11:59:28 nixos xsession[1384]: Initializing  "kded_touchpad" :  "kcminit_touchpad"
Jan 08 11:59:28 nixos xsession[1384]: Initializing  "kcm_access" :  "kcminit_access"
Jan 08 11:59:28 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x1a69e700
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/zrq1vj87rs4vwb18fp4l08a9fyy4qwza-kio-5.41.0-bin/lib/qt-5.9/plugins/kf5/kded/remotenotifier.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/6yq0v7jhd32dciyn6d35gh42yyivzw3q-plasma-workspace-5.11.4-bin/lib/qt-5.9/plugins/kf5/kded/appmenu.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/cb6j4ypj31gijvvbfzxklsx572kpmisb-kio-extras-17.12.0/lib/qt-5.9/plugins/kf5/kded/recentdocumentsnotifier.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/vmajj6d8zsvsysfd3rgk08j03m1plk3q-plasma-desktop-5.11.4/lib/qt-5.9/plugins/kf5/kded/device_automounter.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/zrq1vj87rs4vwb18fp4l08a9fyy4qwza-kio-5.41.0-bin/lib/qt-5.9/plugins/kf5/kded/proxyscout.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/6yq0v7jhd32dciyn6d35gh42yyivzw3q-plasma-workspace-5.11.4-bin/lib/qt-5.9/plugins/kf5/kded/desktopnotifier.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/xfjpx0jxin60nj92mkw6q80apx3l210i-baloo-5.41.0-bin/lib/qt-5.9/plugins/kf5/kded/baloosearchmodule.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/cb6j4ypj31gijvvbfzxklsx572kpmisb-kio-extras-17.12.0/lib/qt-5.9/plugins/kf5/kded/filenamesearchmodule.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/84qviqrzb0s9lk7778fdxrz4xvmgz8fh-bluedevil-5.11.4/lib/qt-5.9/plugins/kf5/kded/bluedevil.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/6yq0v7jhd32dciyn6d35gh42yyivzw3q-plasma-workspace-5.11.4-bin/lib/qt-5.9/plugins/kf5/kded/soliduiserver.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/vmajj6d8zsvsysfd3rgk08j03m1plk3q-plasma-desktop-5.11.4/lib/qt-5.9/plugins/kf5/kded/keyboard.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/il7xmybxbrzqvl5jd1i76q373cbg821x-khotkeys-5.11.4-bin/lib/qt-5.9/plugins/kf5/kded/khotkeys.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/cb6j4ypj31gijvvbfzxklsx572kpmisb-kio-extras-17.12.0/lib/qt-5.9/plugins/kf5/kded/networkwatcher.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/6yq0v7jhd32dciyn6d35gh42yyivzw3q-plasma-workspace-5.11.4-bin/lib/qt-5.9/plugins/kf5/kded/freespacenotifier.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/2ih9vjgldjzn9czbidfl36lacj5s5mxb-kdelibs4support-5.41.0/lib/qt-5.9/plugins/kf5/kded/networkstatus.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/6yq0v7jhd32dciyn6d35gh42yyivzw3q-plasma-workspace-5.11.4-bin/lib/qt-5.9/plugins/kf5/kded/ktimezoned.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/kgshwq1rnw75jw3xh0pcsl9ss5p6d5l8-plasma-nm-5.11.4/lib/qt-5.9/plugins/kf5/kded/networkmanagement.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/0v4vdir89g8kfn3i3rbswzmshb3v3j42-kscreen-5.11.4/lib/qt-5.9/plugins/kf5/kded/kscreen.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/6yq0v7jhd32dciyn6d35gh42yyivzw3q-plasma-workspace-5.11.4-bin/lib/qt-5.9/plugins/kf5/kded/ksysguard.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/6yq0v7jhd32dciyn6d35gh42yyivzw3q-plasma-workspace-5.11.4-bin/lib/qt-5.9/plugins/kf5/kded/solidautoeject.so"
Jan 08 11:59:28 nixos xsession[1384]: kf5.kded: No X-KDE-DBus-ServiceName found in "/nix/store/6yq0v7jhd32dciyn6d35gh42yyivzw3q-plasma-workspace-5.11.4-bin/lib/qt-5.9/plugins/kf5/kded/statusnotifierwatcher.so"
Jan 08 11:59:28 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x1a69e700
Jan 08 11:59:28 nixos xsession[1384]: Connecting to deprecated signal QDBusConnectionInterface::serviceOwnerChanged(QString,QString,QString)
Jan 08 11:59:28 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x1a69e700
Jan 08 11:59:28 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x1a69e700
Jan 08 11:59:28 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x1a69e700
Jan 08 11:59:28 nixos xsession[1384]: dbus-update-activation-environment: warning: error sending to systemd: org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jan 08 11:59:28 nixos xsession[1384]: startkde: Starting up...
Jan 08 11:59:28 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x1a69e700
Jan 08 11:59:28 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x1a69e700
Jan 08 11:59:28 nixos xsession[1384]: removed '/home/imagio/.cache/icon-cache.kcache'
Jan 08 11:59:28 nixos xsession[1384]: 32
Jan 08 11:59:28 nixos kernel: [drm] dc_pre_update_surfaces_to_target: commit 1 surfaces to target 0x1a69e700
Jan 08 11:59:28 nixos redshift[1457]: Using method `randr'.
Jan 08 11:59:28 nixos xsession[1384]: /nix/store/pcf9zyysl37636dhi9xwnfh7vmdgs7yy-xsession: Window manager 'plasma5' not found.
Jan 08 11:59:28 nixos systemd[1377]: Reached target Current graphical user session.
Jan 08 11:59:28 nixos systemd[1377]: Started Redshift colour temperature adjuster.
Jan 08 11:59:28 nixos xsession[1384]: 31
Jan 08 11:59:28 nixos pulseaudio[1437]: E: [pulseaudio] backend-ofono.c: Failed to register as a handsfree audio agent with ofono: org.freedesktop.DBus.Error.ServiceUnknown: The name org.ofono was not provided by any .ser>
Jan 08 11:59:28 nixos kernel: Bluetooth: RFCOMM ver 1.11
Jan 08 11:59:28 nixos kernel: Bluetooth: RFCOMM socket layer initialized
Jan 08 11:59:28 nixos kernel: Bluetooth: RFCOMM TTY layer initialized
Jan 08 11:59:28 nixos bluetoothd[841]: Endpoint registered: sender=:1.41 path=/MediaEndpoint/A2DPSink
Jan 08 11:59:28 nixos bluetoothd[841]: Endpoint registered: sender=:1.41 path=/MediaEndpoint/A2DPSource
Jan 08 11:59:28 nixos pulseaudio[1437]: E: [pulseaudio] bluez4-util.c: org.bluez.Manager.GetProperties() failed: org.freedesktop.DBus.Error.UnknownMethod: Method "GetProperties" with signature "" on interface "org.bluez.M>
Jan 08 11:59:28 nixos systemd[1377]: Started Sound Service.
Jan 08 11:59:28 nixos pulseaudio[1437]: W: [pulseaudio] main.c: Unable to contact D-Bus: org.freedesktop.DBus.Error.NotSupported: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
Jan 08 11:59:28 nixos pulseaudio[1437]: W: [pulseaudio] server-lookup.c: Unable to contact D-Bus: org.freedesktop.DBus.Error.NotSupported: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
Jan 08 11:59:28 nixos pulseaudio[1437]: E: [pulseaudio] main.c: Module load failed.
Jan 08 11:59:28 nixos pulseaudio[1437]: E: [pulseaudio] module.c: Failed to load module "module-jackdbus-detect" (argument: "channels=2"): initialization failed.
Jan 08 11:59:28 nixos pulseaudio[1437]: E: [pulseaudio] module-jackdbus-detect.c: Unable to contact D-Bus session bus: org.freedesktop.DBus.Error.NotSupported: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
Jan 08 11:59:28 nixos rtkit-daemon[1427]: Supervising 8 threads of 1 processes of 1 users.
Jan 08 11:59:28 nixos rtkit-daemon[1427]: Successfully made thread 1445 of process 1437 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:28 nixos rtkit-daemon[1427]: Supervising 7 threads of 1 processes of 1 users.
Jan 08 11:59:28 nixos rtkit-daemon[1427]: Supervising 7 threads of 1 processes of 1 users.
Jan 08 11:59:28 nixos rtkit-daemon[1427]: Successfully made thread 1444 of process 1437 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:28 nixos rtkit-daemon[1427]: Supervising 6 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos avahi-daemon[878]: Registering new address record for fe80::2690:cca6:7fa8:3beb on enp6s0.*.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 6 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Successfully made thread 1443 of process 1437 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 5 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 5 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Successfully made thread 1442 of process 1437 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 4 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 4 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Successfully made thread 1441 of process 1437 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 3 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 3 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Successfully made thread 1440 of process 1437 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 2 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 2 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Successfully made thread 1439 of process 1437 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 1 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 1 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Successfully made thread 1437 of process 1437 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' high priority at nice level -11.
Jan 08 11:59:27 nixos xsession[1384]: E: [pulseaudio] main.c: Daemon startup failed.
Jan 08 11:59:27 nixos systemd[1377]: Starting Sound Service...
Jan 08 11:59:27 nixos pulseaudio[1426]: Failed to initialize daemon.
Jan 08 11:59:27 nixos pulseaudio[1426]: Module load failed.
Jan 08 11:59:27 nixos pulseaudio[1426]: Failed to load module "module-native-protocol-unix" (argument: ""): initialization failed.
Jan 08 11:59:27 nixos pulseaudio[1426]: bind(): Address already in use
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 8 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Successfully made thread 1436 of process 1426 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 7 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 7 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Successfully made thread 1435 of process 1426 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 6 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 6 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Successfully made thread 1434 of process 1426 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 5 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 5 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Successfully made thread 1433 of process 1426 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 4 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 4 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Successfully made thread 1432 of process 1426 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 3 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 3 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Successfully made thread 1431 of process 1426 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 2 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 2 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Successfully made thread 1430 of process 1426 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' RT at priority 5.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 1 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Supervising 1 threads of 1 processes of 1 users.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Successfully made thread 1426 of process 1426 (/nix/store/31yd9xlkmzj6xnm0bzjs9892mf9g7dy3-pulseaudio-11.0/bin/pulseaudio) owned by 'imagio' high priority at nice level -11.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Canary thread running.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Watchdog thread running.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Running.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Successfully limited resources.
Jan 08 11:59:27 nixos rtkit-daemon[1427]: Successfully dropped privileges.

</pre>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33619
