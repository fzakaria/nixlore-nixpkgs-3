From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox in 'master' crashes every time I try to download a file
Date: Thu, 04 May 2017 18:10:42 +0000
Message-ID: <25505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25505
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a recent Nixpkgs git update, my Firefox browser can no longer download files to the local disk. At the point where the file browser is supposed to pop up to let me choose the directory in which to save the file, the entire browser just crashes. The console doesn't say much:

~~~
$ firefox 

(firefox:20999): Gtk-WARNING **: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/bullet-symbolic.svg.
This may indicate that pixbuf loaders or the mime database could not be found.

(firefox:20999): Gtk-WARNING **: Could not find the icon 'user-home-symbolic-ltr'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
        http://icon-theme.freedesktop.org/releases

(firefox:20999): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Trace/breakpoint trap
~~~

This issue occurs in c5badb123a2dd6e2b38dcd2ddbe73e13dc6b554f and earlier. I'll try to find a commit that causes the issue by way of git bisect, but that's no not easy to pull off (for obvious reasons).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25505
