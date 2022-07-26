From: "C-Loftus" <C-Loftus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stepmania crashes on startup
Date: Tue, 26 Jul 2022 03:33:28 +0000
Message-ID: <54227.c1194955947@nixpkgs.nixlore.dev>
In-Reply-To: <54227@nixpkgs.nixlore.dev>
References: <54227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54227#issuecomment-1194955947
X-GitHub-Login: C-Loftus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There still seems to be an issue with the install somehow.
After running `nix-env -i stepmania` and `stepmania` the application crashes.
I get a series of errors relating to the theme. This lack of styling causes the final error `assertion 'style->attach_count > 0' failed` and thus the crash. Would appreciate if anyone knows how to go about fixing this.

I tried this and got a similar error on both Ubuntu 22.04 and 22.04. However, my apologies if this is a dumb error and I should be doing this all on nixos and not just nix on another distro.
Click to Expand Log
```
Gtk-Message: 23:19:22.149: Failed to load module "atk-bridge"

(stepmania:83288): Gtk-WARNING **: 23:19:22.156: Unable to locate theme engine in module_path: "adwaita",

(stepmania:83288): Gtk-WARNING **: 23:19:22.158: Unable to locate theme engine in module_path: "murrine",

(stepmania:83288): Gtk-WARNING **: 23:19:22.158: Unable to locate theme engine in module_path: "murrine",

(stepmania:83288): Gtk-WARNING **: 23:19:22.159: Unable to locate theme engine in module_path: "adwaita",
Gtk-Message: 23:19:22.160: Failed to load module "canberra-gtk-module"

(stepmania:83288): GdkPixbuf-WARNING **: 23:19:22.162: Bug! gdk-pixbuf loader 'png' didn't set an error on failure.

** (stepmania:83288): WARNING **: 23:19:22.162: Pixbuf theme: Cannot load pixmap file /usr/share/themes/Yaru-dark/gtk-2.0/assets/progressbar-horz-trough.png: Failed to load image ?/usr/share/themes/Yaru-dark/gtk-2.0/assets/progressbar-horz-trough.png?: reason not known, probably a corrupt image file

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_width: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_height: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

** (stepmania:83288): WARNING **: 23:19:22.162: Invalid borders specified for theme pixmap:
        /usr/share/themes/Yaru-dark/gtk-2.0/assets/progressbar-horz-trough.png,
borders don't fit within the image

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_width: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.162: gdk_pixbuf_get_height: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): Gtk-WARNING **: 23:19:22.173: Error loading theme icon 'image-missing' for stock: Couldn?t allocate memory for loading PNG

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.196: gdk_pixbuf_get_width: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.196: gdk_pixbuf_get_height: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

** (stepmania:83288): WARNING **: 23:19:22.196: Invalid borders specified for theme pixmap:
        /usr/share/themes/Yaru-dark/gtk-2.0/assets/progressbar-horz-trough.png,
borders don't fit within the image

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.196: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.196: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.196: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.196: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.196: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.196: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.196: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_width: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.197: gdk_pixbuf_get_height: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_width: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_height: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

** (stepmania:83288): WARNING **: 23:19:22.296: Invalid borders specified for theme pixmap:
        /usr/share/themes/Yaru-dark/gtk-2.0/assets/progressbar-horz-trough.png,
borders don't fit within the image

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_width: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.296: gdk_pixbuf_get_height: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_width: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_height: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

** (stepmania:83288): WARNING **: 23:19:22.300: Invalid borders specified for theme pixmap:
        /usr/share/themes/Yaru-dark/gtk-2.0/assets/progressbar-horz-trough.png,
borders don't fit within the image

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_width: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.300: gdk_pixbuf_get_height: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-WARNING **: 23:19:22.300: Bug! gdk-pixbuf loader 'png' didn't set an error on failure.

** (stepmania:83288): WARNING **: 23:19:22.300: Pixbuf theme: Cannot load pixmap file /usr/share/themes/Yaru-dark/gtk-2.0/assets/progressbar-horz.png: Failed to load image ?/usr/share/themes/Yaru-dark/gtk-2.0/assets/progressbar-horz.png?: reason not known, probably a corrupt image file


(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_width: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_height: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

** (stepmania:83288): WARNING **: 23:19:22.301: Invalid borders specified for theme pixmap:
        /usr/share/themes/Yaru-dark/gtk-2.0/assets/progressbar-horz.png,
borders don't fit within the image

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_n_channels: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_pixels_with_length: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_rowstride: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_width: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): GdkPixbuf-CRITICAL **: 23:19:22.301: gdk_pixbuf_get_height: assertion 'GDK_IS_PIXBUF (pixbuf)' failed

(stepmania:83288): Gtk-CRITICAL **: 23:19:22.314: IA__gtk_style_detach: assertion 'style->attach_count > 0' failed
Fatal: crash from within the crash signal handler
```
