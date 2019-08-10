From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] utsushi: init at 3.57.0
Date: Sat, 10 Aug 2019 04:23:39 +0000
Message-ID: <65223.c520116700@nixpkgs.nixlore.dev>
In-Reply-To: <65223@nixpkgs.nixlore.dev>
References: <65223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65223#issuecomment-520116700
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien @yegortimoshenko i probably did not reboot, here is the latest

xsane

```
[thedavidmeister@nixos:~]$ xsane

(xsane:1903): Gtk-WARNING **: 14:22:33.899: Unable to locate theme engine in module_path: "adwaita",

(xsane:1903): Gtk-WARNING **: 14:22:33.903: Unable to locate theme engine in module_path: "adwaita",
2019-Aug-10 14:22:34.153609[140591011195520]: duplicate key:26:combo007.udi = combo::?adf=esci:usb:04b8:0176&fb=esci:gt-s650:usb:04b8:013c
2019-Aug-10 14:22:34.153885[140591011195520]: duplicate key:30:combo007.udi = combo::?adf=esci:usb:04b8:016b&fb=esci:gt-s650:usb:04b8:013d
2019-Aug-10 14:22:34.153967[140591011195520]: duplicate key:31:combo007.udi = combo::?adf=esci:usb:04b8:0176&fb=esci:gt-s650:usb:04b8:013d
2019-Aug-10 14:22:34.154945[140591011195520]: no such file: /nix/store/4c3wc2ywgysci5l93nn6kwalsssqqkxw-imagescanv3-3.57.0/etc/utsushi/utsushi.conf
2019-Aug-10 14:22:44.590940[140591011195520]: falling back to device defaults
2019-Aug-10 14:22:44.596877[140591011195520]: disabling flip-side scan parameter support
2019-Aug-10 14:22:58.033103[140590813935360]: assuming top-to-bottom scan direction
2019-Aug-10 14:23:00.205905[140591011195520]: sane_utsushi_set_io_mode: Operation not supported
2019-Aug-10 14:23:03.394898[140591011195520]: sane_utsushi_read: End of file reached

(xsane:1903): Gtk-CRITICAL **: 14:23:03.435: IA__gtk_widget_set_sensitive: assertion 'GTK_IS_WIDGET (widget)' failed

```

utsushi

```
[thedavidmeister@nixos:~]$ utsushi 

(utsushi-scan-gtkmm:2444): Gtk-WARNING **: 14:24:14.980: Unable to locate theme engine in module_path: "adwaita",

(utsushi-scan-gtkmm:2444): Gtk-WARNING **: 14:24:15.054: Unable to locate theme engine in module_path: "adwaita",
2019-Aug-10 14:24:15.188426[139998712957504]: duplicate key:26:combo007.udi = combo::?adf=esci:usb:04b8:0176&fb=esci:gt-s650:usb:04b8:013c
2019-Aug-10 14:24:15.189154[139998712957504]: duplicate key:30:combo007.udi = combo::?adf=esci:usb:04b8:016b&fb=esci:gt-s650:usb:04b8:013d
2019-Aug-10 14:24:15.189363[139998712957504]: duplicate key:31:combo007.udi = combo::?adf=esci:usb:04b8:0176&fb=esci:gt-s650:usb:04b8:013d
2019-Aug-10 14:24:15.191404[139998712957504]: no such file: /nix/store/4c3wc2ywgysci5l93nn6kwalsssqqkxw-imagescanv3-3.57.0/etc/utsushi/utsushi.conf
2019-Aug-10 14:24:15.907100[139998712957504]: falling back to device defaults
2019-Aug-10 14:24:15.917235[139998712957504]: disabling flip-side scan parameter support
2019-Aug-10 14:24:35.610428[139998485542656]: assuming top-to-bottom scan direction
```
looks good!
