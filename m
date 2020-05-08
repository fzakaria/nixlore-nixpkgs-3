From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 5.7.3 -> 5.7.5
Date: Fri, 08 May 2020 19:04:48 +0000
Message-ID: <86995.c625969456@nixpkgs.nixlore.dev>
In-Reply-To: <86995@nixpkgs.nixlore.dev>
References: <86995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86995#issuecomment-625969456
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronjanse
Okay, that got me to another error:
```
2020-05-08 12:03:34,410 | WARNING | ulauncher.utils.image_loader: load_image() | Could not load image /home/ryantm/.nix-profile/share/ulauncher/media/gear.svg. E: gdk-pixbuf-error-quark: Couldn’t recognize the image file format for file “/home/ryantm/.nix-profile/share/ulauncher/media/gear.svg” (3)
2020-05-08 12:03:34,411 | ERROR | ulauncher: except_hook() | Uncaught exception
Traceback (most recent call last):
  File "/nix/store/kyk0ngvrp32yfgbpcmnzkhn2ykbbzfis-ulauncher-5.7.5/bin/..ulauncher-wrapped-wrapped", line 29, in <module>
    main()
  File "/nix/store/kyk0ngvrp32yfgbpcmnzkhn2ykbbzfis-ulauncher-5.7.5/lib/python3.7/site-packages/ulauncher/main.py", line 128, in main
    window = UlauncherWindow.get_instance()
  File "/nix/store/kyk0ngvrp32yfgbpcmnzkhn2ykbbzfis-ulauncher-5.7.5/lib/python3.7/site-packages/ulauncher/utils/decorator/singleton.py", line 19, in wrapper
    instance = fn(*args, **kwargs)
  File "/nix/store/kyk0ngvrp32yfgbpcmnzkhn2ykbbzfis-ulauncher-5.7.5/lib/python3.7/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 55, in get_instance
    return cls()
  File "/nix/store/kyk0ngvrp32yfgbpcmnzkhn2ykbbzfis-ulauncher-5.7.5/lib/python3.7/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 65, in __new__
    new_object.finish_initializing(builder)
  File "/nix/store/kyk0ngvrp32yfgbpcmnzkhn2ykbbzfis-ulauncher-5.7.5/lib/python3.7/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 98, in finish_initializing
    self.init_theme()
  File "/nix/store/kyk0ngvrp32yfgbpcmnzkhn2ykbbzfis-ulauncher-5.7.5/lib/python3.7/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 226, in init_theme
    self._render_prefs_icon()
  File "/nix/store/kyk0ngvrp32yfgbpcmnzkhn2ykbbzfis-ulauncher-5.7.5/lib/python3.7/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 357, in _render_prefs_icon
    surface = Gdk.cairo_surface_create_from_pixbuf(prefs_pixbuf, scale_factor, self.get_window())
TypeError: Argument 0 does not allow None as a value
```
