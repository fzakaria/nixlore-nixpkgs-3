From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Tue, 20 Jun 2017 22:04:11 +0000
Message-ID: <24986.c309905055@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-309905055
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the problem I was getting with the settings was not related to the glib schema compilation. I found out that the fix was to install `gnome3.dconf` system-wide. For some reason just adding it to `buildInputs` doesn't work. 

I reverted the schema back to how it was before, which seems to be working. 

The on-screen keyboard is now in a usable state. I'm now working on getting rid of the remaining warnings that show up at the start of the program: 

``` 
** (.onboard-wrapped:16998): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
14:40:03.814 WARNING Onboard.Keyboard: Atspi typelib missing, at-spi key-synth unavailable
14:40:03.824 WARNING Onboard.AtspiStateTracker: Atspi typelib missing, auto-show unavailable
14:40:03.851 WARNING Config: mousetweaks GSettings schema not found, mousetweaks integration disabled.

(onboard:16998): Gtk-WARNING **: Theme parsing error: gtk.css:68:35: The style property GtkButton:child-displacement-x is deprecated and shouldn't be used anymore. It will be removed in a future version

(onboard:16998): Gtk-WARNING **: Theme parsing error: gtk.css:69:35: The style property GtkButton:child-displacement-y is deprecated and shouldn't be used anymore. It will be removed in a future version

(onboard:16998): Gtk-WARNING **: Theme parsing error: gtk.css:73:46: The style property GtkScrolledWindow:scrollbars-within-bevel is deprecated and shouldn't be used anymore. It will be removed in a future version
```
