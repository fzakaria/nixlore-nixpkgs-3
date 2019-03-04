From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quodlibet-full fails to install on nixos-unstable
Date: Mon, 04 Mar 2019 12:01:32 +0000
Message-ID: <53938.c469228094@nixpkgs.nixlore.dev>
In-Reply-To: <53938@nixpkgs.nixlore.dev>
References: <53938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53938#issuecomment-469228094
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get quite a bit further, attempting to build `quodlibet` rather than `quodlibet-full`.

The entire test suite finishes, then reports three test failures related to icons and GTK / GDK.
```
=================================== FAILURES ===================================
__________________________ TIconTheme.test_icon_theme __________________________

self = <tests.test_icons.TIconTheme testMethod=test_icon_theme>

    def test_icon_theme(self):
        theme = Gtk.IconTheme.get_default()
        theme.append_search_path(quodlibet.get_image_dir())

        for i in [
            "io.github.quodlibet.QuodLibet",
            "exfalso",
            "quodlibet-missing-cover"
        ]:
>           self.failUnless(theme.has_icon(i))
E           AssertionError: False is not true

tests/test_icons.py:25: AssertionError
_______________________ TTrayIcon.test_get_paused_pixbuf _______________________

self = <tests.plugin.test_trayicon.TTrayIcon testMethod=test_get_paused_pixbuf>

    def test_get_paused_pixbuf(self):
        get_paused_pixbuf = \
            self.modules["Tray Icon"].systemtray.get_paused_pixbuf

>       self.assertTrue(get_paused_pixbuf((1, 1), 0))
E       AssertionError: None is not true

tests/plugin/test_trayicon.py:54: AssertionError
____________________ TTrayIcon.test_new_with_paused_emblem _____________________

self = <tests.plugin.test_trayicon.TTrayIcon testMethod=test_new_with_paused_emblem>

    def test_new_with_paused_emblem(self):
        new_with_paused_emblem = \
            self.modules["Tray Icon"].systemtray.new_with_paused_emblem

        # too small source pixbuf
        for w, h in [(150, 1), (1, 150), (1, 1)]:
            pb = GdkPixbuf.Pixbuf.new(GdkPixbuf.Colorspace.RGB, True, 8, w, h)
            success, new = new_with_paused_emblem(pb)
            self.assertFalse(success)
            self.assertTrue(new)

        # those should work
        for w, h in [(20, 20), (10, 10), (5, 5), (150, 5), (5, 150)]:
            pb = GdkPixbuf.Pixbuf.new(GdkPixbuf.Colorspace.RGB, True, 8, w, h)
            success, new = new_with_paused_emblem(pb)
>           self.assertTrue(success)
E           AssertionError: False is not true

tests/plugin/test_trayicon.py:73: AssertionError
=============================== warnings summary ===============================
[...removed...]
======= 3 failed, 2963 passed, 70 skipped, 107 warnings in 68.97 seconds =======
builder for '/nix/store/zx76j9vclarm1qjpzs0qc2mc3sc0rkzc-quodlibet-4.2.1.drv' failed with exit code 1
error: build of '/nix/store/zx76j9vclarm1qjpzs0qc2mc3sc0rkzc-quodlibet-4.2.1.drv' failed
```
