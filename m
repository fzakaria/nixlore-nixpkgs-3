From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-workbench: 8.0.14 -> 8.0.15
Date: Tue, 09 Apr 2019 22:47:05 +0000
Message-ID: <57328.c481468073@nixpkgs.nixlore.dev>
In-Reply-To: <57328@nixpkgs.nixlore.dev>
References: <57328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57328#issuecomment-481468073
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Not caused by this change, but FYI this package doesn't work very well within a KDE desktop environment.

It's unable to make any connections to MySQL servers if you don't have `gnome3.gnome-keyring` service activated due to the error "The name org.freedesktop.secrets was not provided by any .service files". I don't know if NixOS has any concept of packages that rely on other services being installed to run properly because they need to talk to them via DBus, or if there's some way this should be documented.

It also seems to be hard-coded into using the Adwaita GTK theme instead of whatever GTK theme is set by `kde-gtk-config`. I even tried setting GTK override env vars like `GTK_THEME` and it didn't seem to have any effect. It keeps generating errors like "Error loading theme icon 'window-close' for stock: Icon 'window-close' not present in theme Adwaita". Unfortunately I don't know enough about GTK to diagnose exactly what is causing this.
