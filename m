From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome3 Activities window crashes
Date: Fri, 06 Feb 2015 16:45:23 +0000
Message-ID: <6191.c73267707@nixpkgs.nixlore.dev>
In-Reply-To: <6191@nixpkgs.nixlore.dev>
References: <6191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6191#issuecomment-73267707
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just reproduced on a VM by reordering icons in the activity bar:
```
-- Logs begin at Thu 2014-04-03 14:20:41 CEST, end at Fri 2015-02-06 17:43:46 CET. --
Feb 06 17:43:00 nixos systemd-logind[27111]: Removed session c1.
Feb 06 17:43:00 nixos systemd[1]: Stopping User Manager for UID 132...
Feb 06 17:43:00 nixos systemd[27137]: Stopping Default.
Feb 06 17:43:00 nixos systemd[27137]: Stopped target Default.
Feb 06 17:43:00 nixos systemd[27137]: Stopping SSH Agent...
Feb 06 17:43:00 nixos systemd[27137]: Stopped SSH Agent.
Feb 06 17:43:00 nixos systemd[27137]: Stopping -.slice.
Feb 06 17:43:00 nixos systemd[27137]: Removed slice -.slice.
Feb 06 17:43:00 nixos systemd[27137]: Starting Shutdown.
Feb 06 17:43:00 nixos systemd[27137]: Reached target Shutdown.
Feb 06 17:43:00 nixos systemd[27137]: Starting Exit the Session...
Feb 06 17:43:00 nixos systemd[27137]: Stopping Basic System.
Feb 06 17:43:00 nixos systemd[27137]: Stopped target Basic System.
Feb 06 17:43:00 nixos systemd[27137]: Stopping Paths.
Feb 06 17:43:00 nixos systemd[27137]: Stopped target Paths.
Feb 06 17:43:00 nixos systemd[27137]: Stopping Timers.
Feb 06 17:43:00 nixos systemd[27137]: Stopped target Timers.
Feb 06 17:43:00 nixos systemd[27137]: Stopping Sockets.
Feb 06 17:43:00 nixos systemd[27137]: Stopped target Sockets.
Feb 06 17:43:00 nixos systemd[27138]: pam_unix(systemd-user:session): session closed for user gdm
Feb 06 17:43:00 nixos systemd[27137]: Received SIGRTMIN+24 from PID 28187 (kill).
Feb 06 17:43:00 nixos systemd[1]: Stopped User Manager for UID 132.
Feb 06 17:43:00 nixos systemd[1]: Stopping user-132.slice.
Feb 06 17:43:00 nixos systemd[1]: Removed slice user-132.slice.
Feb 06 17:43:03 nixos gnome-session[27926]: (.gnome-shell-wrapped:27981): Gjs-WARNING **: JS ERROR: Exception in callback for signal: allocated-size-changed: TypeError: this._scrollView.get_effect(...) is null
Feb 06 17:43:03 nixos gnome-session[27926]: AllView<.adaptToSize@resource:///org/gnome/shell/ui/appDisplay.js:606
Feb 06 17:43:03 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:03 nixos gnome-session[27926]: AppDisplay<._onAllocatedSizeChanged@resource:///org/gnome/shell/ui/appDisplay.js:841
Feb 06 17:43:03 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:03 nixos gnome-session[27926]: _emit@resource:///org/gnome/gjs/modules/signals.js:124
Feb 06 17:43:03 nixos gnome-session[27926]: ViewStackLayout<.vfunc_allocate@resource:///org/gnome/shell/ui/appDisplay.js:729
Feb 06 17:43:03 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:03 nixos gnome-session[27926]: _parent@resource:///org/gnome/gjs/modules/lang.js:131
Feb 06 17:43:03 nixos gnome-session[27926]: ControlsLayout<.vfunc_allocate@resource:///org/gnome/shell/ui/overviewControls.js:505
Feb 06 17:43:03 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:03 nixos gnome-session[27926]: LayoutManager<._init/<@resource:///org/gnome/shell/ui/layout.js:174
Feb 06 17:43:03 nixos gnome-session[27926]: (.gnome-shell-wrapped:27981): Gjs-WARNING **: JS ERROR: Exception in callback for signal: allocated-size-changed: TypeError: this._scrollView.get_effect(...) is null
Feb 06 17:43:03 nixos gnome-session[27926]: AllView<.adaptToSize@resource:///org/gnome/shell/ui/appDisplay.js:606
Feb 06 17:43:03 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:03 nixos gnome-session[27926]: AppDisplay<._onAllocatedSizeChanged@resource:///org/gnome/shell/ui/appDisplay.js:841
Feb 06 17:43:03 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:03 nixos gnome-session[27926]: _emit@resource:///org/gnome/gjs/modules/signals.js:124
Feb 06 17:43:03 nixos gnome-session[27926]: ViewStackLayout<.vfunc_allocate@resource:///org/gnome/shell/ui/appDisplay.js:729
Feb 06 17:43:03 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:03 nixos gnome-session[27926]: _parent@resource:///org/gnome/gjs/modules/lang.js:131
Feb 06 17:43:03 nixos gnome-session[27926]: ControlsLayout<.vfunc_allocate@resource:///org/gnome/shell/ui/overviewControls.js:505
Feb 06 17:43:03 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:03 nixos gnome-session[27926]: LayoutManager<._init/<@resource:///org/gnome/shell/ui/layout.js:174
Feb 06 17:43:03 nixos gnome-session[27926]: (.gnome-shell-wrapped:27981): Gjs-WARNING **: JS ERROR: Exception in callback for signal: allocated-size-changed: TypeError: this._scrollView.get_effect(...) is null
Feb 06 17:43:03 nixos gnome-session[27926]: AllView<.adaptToSize@resource:///org/gnome/shell/ui/appDisplay.js:606
Feb 06 17:43:03 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:03 nixos gnome-session[27926]: AppDisplay<._onAllocatedSizeChanged@resource:///org/gnome/shell/ui/appDisplay.js:841
Feb 06 17:43:03 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:03 nixos gnome-session[27926]: _emit@resource:///org/gnome/gjs/modules/signals.js:124
Feb 06 17:43:03 nixos gnome-session[27926]: ViewStackLayout<.vfunc_allocate@resource:///org/gnome/shell/ui/appDisplay.js:729
Feb 06 17:43:03 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:03 nixos gnome-session[27926]: _parent@resource:///org/gnome/gjs/modules/lang.js:131
Feb 06 17:43:03 nixos gnome-session[27926]: ControlsLayout<.vfunc_allocate@resource:///org/gnome/shell/ui/overviewControls.js:505
Feb 06 17:43:03 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:03 nixos gnome-session[27926]: LayoutManager<._init/<@resource:///org/gnome/shell/ui/layout.js:174
Feb 06 17:43:20 nixos gnome-session[27926]: (.gnome-shell-wrapped:27981): Gjs-WARNING **: JS ERROR: Exception in callback for signal: allocated-size-changed: TypeError: this._scrollView.get_effect(...) is null
Feb 06 17:43:20 nixos gnome-session[27926]: AllView<.adaptToSize@resource:///org/gnome/shell/ui/appDisplay.js:606
Feb 06 17:43:20 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:20 nixos gnome-session[27926]: AppDisplay<._onAllocatedSizeChanged@resource:///org/gnome/shell/ui/appDisplay.js:841
Feb 06 17:43:20 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:20 nixos gnome-session[27926]: _emit@resource:///org/gnome/gjs/modules/signals.js:124
Feb 06 17:43:20 nixos gnome-session[27926]: ViewStackLayout<.vfunc_allocate@resource:///org/gnome/shell/ui/appDisplay.js:729
Feb 06 17:43:20 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:20 nixos gnome-session[27926]: _parent@resource:///org/gnome/gjs/modules/lang.js:131
Feb 06 17:43:20 nixos gnome-session[27926]: ControlsLayout<.vfunc_allocate@resource:///org/gnome/shell/ui/overviewControls.js:505
Feb 06 17:43:20 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:20 nixos gnome-session[27926]: LayoutManager<._init/<@resource:///org/gnome/shell/ui/layout.js:174
Feb 06 17:43:21 nixos gnome-session[27926]: (.gnome-shell-wrapped:27981): Gjs-WARNING **: JS ERROR: Exception in callback for signal: allocated-size-changed: TypeError: this._scrollView.get_effect(...) is null
Feb 06 17:43:21 nixos gnome-session[27926]: AllView<.adaptToSize@resource:///org/gnome/shell/ui/appDisplay.js:606
Feb 06 17:43:21 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:21 nixos gnome-session[27926]: AppDisplay<._onAllocatedSizeChanged@resource:///org/gnome/shell/ui/appDisplay.js:841
Feb 06 17:43:21 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:21 nixos gnome-session[27926]: _emit@resource:///org/gnome/gjs/modules/signals.js:124
Feb 06 17:43:21 nixos gnome-session[27926]: ViewStackLayout<.vfunc_allocate@resource:///org/gnome/shell/ui/appDisplay.js:729
Feb 06 17:43:21 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:21 nixos gnome-session[27926]: _parent@resource:///org/gnome/gjs/modules/lang.js:131
Feb 06 17:43:21 nixos gnome-session[27926]: ControlsLayout<.vfunc_allocate@resource:///org/gnome/shell/ui/overviewControls.js:505
Feb 06 17:43:21 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:21 nixos gnome-session[27926]: LayoutManager<._init/<@resource:///org/gnome/shell/ui/layout.js:174
Feb 06 17:43:22 nixos gnome-session[27926]: (.gnome-shell-wrapped:27981): Gjs-WARNING **: JS ERROR: Exception in callback for signal: allocated-size-changed: TypeError: this._scrollView.get_effect(...) is null
Feb 06 17:43:22 nixos gnome-session[27926]: AllView<.adaptToSize@resource:///org/gnome/shell/ui/appDisplay.js:606
Feb 06 17:43:22 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:22 nixos gnome-session[27926]: AppDisplay<._onAllocatedSizeChanged@resource:///org/gnome/shell/ui/appDisplay.js:841
Feb 06 17:43:22 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:22 nixos gnome-session[27926]: _emit@resource:///org/gnome/gjs/modules/signals.js:124
Feb 06 17:43:22 nixos gnome-session[27926]: ViewStackLayout<.vfunc_allocate@resource:///org/gnome/shell/ui/appDisplay.js:729
Feb 06 17:43:22 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:22 nixos gnome-session[27926]: _parent@resource:///org/gnome/gjs/modules/lang.js:131
Feb 06 17:43:22 nixos gnome-session[27926]: ControlsLayout<.vfunc_allocate@resource:///org/gnome/shell/ui/overviewControls.js:505
Feb 06 17:43:22 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:22 nixos gnome-session[27926]: LayoutManager<._init/<@resource:///org/gnome/shell/ui/layout.js:174
Feb 06 17:43:22 nixos gnome-session[27926]: DashSpacer<.vfunc_get_preferred_width@resource:///org/gnome/shell/ui/overviewControls.js:380
Feb 06 17:43:22 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:22 nixos gnome-session[27926]: LayoutManager<._updateRegions@resource:///org/gnome/shell/ui/layout.js:959
Feb 06 17:43:22 nixos gnome-session[27926]: wrapper@resource:///org/gnome/gjs/modules/lang.js:169
Feb 06 17:43:22 nixos gnome-session[27926]: Window manager warning: Log level 6: The program '.gnome-shell-wrapped' received an X Window System error.
Feb 06 17:43:22 nixos gnome-session[27926]: This probably reflects a bug in the program.
Feb 06 17:43:22 nixos gnome-session[27926]: The error was 'BadCursor (invalid Cursor parameter)'.
Feb 06 17:43:22 nixos gnome-session[27926]: (Details: serial 4847 error_code 6 request_code 95 (core protocol) minor_code 0)
Feb 06 17:43:22 nixos gnome-session[27926]: (Note to programmers: normally, X errors are reported asynchronously;
Feb 06 17:43:22 nixos gnome-session[27926]: that is, you will receive the error a while after causing it.
Feb 06 17:43:22 nixos gnome-session[27926]: To debug your program, run it with the GDK_SYNCHRONIZE environment
Feb 06 17:43:22 nixos gnome-session[27926]: variable to change this behavior. You can then get a meaningful
Feb 06 17:43:22 nixos gnome-session[27926]: backtrace from your debugger if you break on the gdk_x_error() function.)
Feb 06 17:43:22 nixos kernel: traps: .gnome-shell-wr[27981] trap int3 ip:7fb8b1bc00aa sp:7fffac2245d0 error:0
Feb 06 17:43:22 nixos gnome-session[27926]: .gnome-session-wrapped[27926]: WARNING: Application 'gnome-shell.desktop' killed by signal 5
Feb 06 17:43:22 nixos .gnome-session-wrapped[27926]: WARNING: Application 'gnome-shell.desktop' killed by signal 5
Feb 06 17:43:22 nixos polkitd[27121]: Unregistered Authentication Agent for unix-session:7 (system bus name :1.79, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8) (disconnected from bus)
Feb 06 17:43:22 nixos org.gtk.Private.UDisks2VolumeMonitor[27930]: ### debug: Name owner ':1.10' vanished
Feb 06 17:43:22 nixos org.gtk.Private.MTPVolumeMonitor[27930]: ### debug: Name owner ':1.10' vanished
Feb 06 17:43:22 nixos org.gtk.Private.GPhoto2VolumeMonitor[27930]: ### debug: Name owner ':1.10' vanished
Feb 06 17:43:22 nixos systemd-journal[976]: Suppressed 50 messages from /system.slice/display-manager.service
Feb 06 17:43:22 nixos gdm-Xorg-:0[27726]: (II) VBoxVideo(0): EDID vendor "VBX", prod id 0
Feb 06 17:43:22 nixos gdm-Xorg-:0[27726]: (II) VBoxVideo(0): DDCModeFromDetailedTiming: 921x524 Warning: We only handle separate sync.
Feb 06 17:43:22 nixos gdm-Xorg-:0[27726]: (II) VBoxVideo(0): Using hsync ranges from config file
Feb 06 17:43:22 nixos gdm-Xorg-:0[27726]: (II) VBoxVideo(0): Using vrefresh ranges from config file
Feb 06 17:43:22 nixos gdm-Xorg-:0[27726]: (II) VBoxVideo(0): Printing DDC gathered Modelines:
Feb 06 17:43:22 nixos gdm-Xorg-:0[27726]: (II) VBoxVideo(0): Modeline "921x524"x0.0   29.47  921 923 925 927  524 526 528 530 -hsync -vsync (31.8 kHz eP)
Feb 06 17:43:22 nixos gnome-session[27926]: pci id for fd 9: 80ee:beef, driver (null)
Feb 06 17:43:22 nixos gnome-session[27926]: libGL error: dlopen /run/opengl-driver/lib/dri/vboxvideo_dri.so failed (/run/opengl-driver/lib/dri/vboxvideo_dri.so: cannot open shared object file: No such file or directory)
Feb 06 17:43:22 nixos gnome-session[27926]: libGL error: unable to load driver: vboxvideo_dri.so
Feb 06 17:43:22 nixos gnome-session[27926]: libGL error: driver pointer missing
Feb 06 17:43:22 nixos gnome-session[27926]: libGL error: failed to load driver: vboxvideo
Feb 06 17:43:23 nixos dbus[27099]: [system] Activating via systemd: service name='org.freedesktop.GeoClue2' unit='geoclue.service'
Feb 06 17:43:23 nixos dbus[27099]: [system] Activation via systemd failed for unit 'geoclue.service': Unit geoclue.service failed to load: No such file or directory.
Feb 06 17:43:23 nixos polkitd[27121]: Registered Authentication Agent for unix-session:7 (system bus name :1.88 [/nix/store/axhd2mx6gapdgp6bdy36kiwkmjc0a3r5-gnome-shell-3.12.2/bin/.gnome-shell-wrapped], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
Feb 06 17:43:23 nixos org.gtk.Private.UDisks2VolumeMonitor[27930]: ### debug: in handle_supported
Feb 06 17:43:23 nixos org.gtk.Private.UDisks2VolumeMonitor[27930]: ### debug: in handle_list
Feb 06 17:43:23 nixos org.gtk.Private.MTPVolumeMonitor[27930]: ### debug: in handle_supported
Feb 06 17:43:23 nixos org.gtk.Private.MTPVolumeMonitor[27930]: ### debug: in handle_list
Feb 06 17:43:23 nixos org.gtk.Private.GPhoto2VolumeMonitor[27930]: ### debug: in handle_supported
Feb 06 17:43:23 nixos org.gtk.Private.GPhoto2VolumeMonitor[27930]: ### debug: in handle_list
Feb 06 17:43:23 nixos gnome-session[27926]: Gjs-Message: JS LOG: Failed to add search provider /run/current-system/sw/share/gnome-shell/search-providers/seahorse-search-provider.ini: TypeError: appInfo is null
Feb 06 17:43:23 nixos gnome-session[27926]: Gjs-Message: JS LOG: No permission to trigger offline updates: Polkit.Error: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: Action org.freedesktop.packagekit.trigger-offline-update is not registered
Feb 06 17:43:23 nixos gnome-session[27926]: Gjs-Message: JS LOG: GNOME Shell started at Fri Feb 06 2015 17:43:23 GMT+0100 (CET)
Feb 06 17:43:23 nixos gnome-session[27926]: Gjs-Message: JS LOG: Extension workspace-indicator@gnome-shell-extensions.gcampax.github.com already installed in /home/lethal/.local/share/gnome-shell/extensions/workspace-indicator@gnome-shell-extensions.gcampax.github.com. /run/current-system/sw/share/gnome-shell/extensions/workspace-indicator@gnome-shell-extensions.gcampax.github.com will not be loaded
Feb 06 17:43:23 nixos gdm-Xorg-:0[27726]: (II) VBoxVideo(0): EDID vendor "VBX", prod id 0
Feb 06 17:43:23 nixos gdm-Xorg-:0[27726]: (II) VBoxVideo(0): DDCModeFromDetailedTiming: 921x524 Warning: We only handle separate sync.
Feb 06 17:43:23 nixos gdm-Xorg-:0[27726]: (II) VBoxVideo(0): Using hsync ranges from config file
Feb 06 17:43:23 nixos gdm-Xorg-:0[27726]: (II) VBoxVideo(0): Using vrefresh ranges from config file
Feb 06 17:43:23 nixos gdm-Xorg-:0[27726]: (II) VBoxVideo(0): Printing DDC gathered Modelines:
Feb 06 17:43:23 nixos gdm-Xorg-:0[27726]: (II) VBoxVideo(0): Modeline "921x524"x0.0   29.47  921 923 925 927  524 526 528 530 -hsync -vsync (31.8 kHz eP)
Feb 06 17:43:23 nixos gnome-session[27926]: Gjs-Message: JS LOG: Error calling StartServiceByName for org.freedesktop.GeoClue2: GDBus.Error:org.freedesktop.systemd1.LoadFailed: Unit geoclue.service failed to load: No such file or directory.
Feb 06 17:43:23 nixos gnome-session[27926]: (.gnome-shell-wrapped:28201): Gjs-WARNING **: JS ERROR: could not get remote objects for service org.gnome.SettingsDaemon.Smartcard path /org/gnome/SettingsDaemon/Smartcard: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.SettingsDaemon.Smartcard was not provided by any .service files
Feb 06 17:43:23 nixos gnome-session[27926]: _proxyInvoker/asyncCallback@resource:///org/gnome/gjs/modules/overrides/Gio.js:83
Feb 06 17:43:24 nixos org.gnome.Shell.CalendarServer[27930]: (.gnome-shell-calendar-server-wrapped:28001): libecal-CRITICAL **: e_cal_client_set_default_timezone: assertion 'zone != NULL' failed
Feb 06 17:43:24 nixos org.gnome.Shell.CalendarServer[27930]: (.gnome-shell-calendar-server-wrapped:28001): libecal-CRITICAL **: e_cal_client_set_default_timezone: assertion 'zone != NULL' failed
Feb 06 17:43:46 nixos gnome-session[27926]: Window manager warning: Log level 16: AT-SPI: Error in GetItems, sender=org.freedesktop.DBus, error=The name :1.0 was not provided by any .service files
Feb 06 17:43:46 nixos gnome-session[27926]: Window manager warning: Log level 16: AT-SPI: Error in GetItems, sender=org.freedesktop.DBus, error=The name :1.5 was not provided by any .service files
```
I never did that before :) Will see how this can be fixed.
