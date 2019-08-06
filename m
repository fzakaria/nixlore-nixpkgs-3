From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] utsushi: init at 3.57.0
Date: Tue, 06 Aug 2019 07:26:41 +0000
Message-ID: <65223.c518543671@nixpkgs.nixlore.dev>
In-Reply-To: <65223@nixpkgs.nixlore.dev>
References: <65223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65223#issuecomment-518543671
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien 

latest is that `utsushi` _mostly_ works (it complains about a config file on launch)

```
[thedavidmeister@nixos:~/nixpkgs]$ utsushi 

(utsushi-scan-gtkmm:16750): Gtk-WARNING **: 16:58:14.446: Unable to locate theme engine in module_path: "adwaita",

(utsushi-scan-gtkmm:16750): Gtk-WARNING **: 16:58:14.449: Unable to locate theme engine in module_path: "adwaita",
2019-Aug-06 16:58:14.452841[140027803146816]: duplicate key:26:combo007.udi = combo::?adf=esci:usb:04b8:0176&fb=esci:gt-s650:usb:04b8:013c
2019-Aug-06 16:58:14.453012[140027803146816]: duplicate key:30:combo007.udi = combo::?adf=esci:usb:04b8:016b&fb=esci:gt-s650:usb:04b8:013d
2019-Aug-06 16:58:14.453123[140027803146816]: duplicate key:31:combo007.udi = combo::?adf=esci:usb:04b8:0176&fb=esci:gt-s650:usb:04b8:013d
2019-Aug-06 16:58:14.453594[140027803146816]: no such file: /nix/store/4c3wc2ywgysci5l93nn6kwalsssqqkxw-imagescanv3-3.57.0/etc/utsushi/utsushi.conf
2019-Aug-06 16:58:14.617730[140027803146816]: falling back to device defaults
2019-Aug-06 16:58:14.623712[140027803146816]: disabling flip-side scan parameter support
2019-Aug-06 16:58:38.626148[140027626374912]: assuming top-to-bottom scan direction
```

and `xsane` does not work, still erroring on `convert`

```
[thedavidmeister@nixos:~/nixpkgs]$ xsane

(xsane:21488): Gtk-WARNING **: 17:23:03.112: Unable to locate theme engine in module_path: "adwaita",

(xsane:21488): Gtk-WARNING **: 17:23:03.115: Unable to locate theme engine in module_path: "adwaita",
sh: convert: command not found
```
