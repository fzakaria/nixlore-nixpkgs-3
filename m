From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system-config-printer: displays warnings when started
Date: Tue, 26 Dec 2017 14:58:20 +0000
Message-ID: <33075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33075
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This is just a minor issue, and likely an upstream issue:

```
(system-config-printer.py:4825): Gtk-WARNING **: Theme parsing error: gtk.css:68:35: The style property GtkButton:child-displacement-x is deprecated and shouldn't be used anymore. It will be removed in a future version

(system-config-printer.py:4825): Gtk-WARNING **: Theme parsing error: gtk.css:69:35: The style property GtkButton:child-displacement-y is deprecated and shouldn't be used anymore. It will be removed in a future version

(system-config-printer.py:4825): Gtk-WARNING **: Theme parsing error: gtk.css:73:46: The style property GtkScrolledWindow:scrollbars-within-bevel is deprecated and shouldn't be used anymore. It will be removed in a future version

(system-config-printer.py:4825): Gtk-WARNING **: Allocating size to GtkToolItem 0x2965f20 without calling gtk_widget_get_preferred_width/height(). How does the code know the size to allocate?
```

### Steps to reproduce
I used 68bcfb32699b32f802c797f8629b4d507cd1b10a and I tested that system-config-printer can at least start and display some part of Cups configuration. 

## Technical details
I run a stable 17.09 system (latest available) with system-config-printer coming from master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33075
