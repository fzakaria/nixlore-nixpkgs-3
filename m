From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-workbench: 8.0.14 -> 8.0.15
Date: Tue, 09 Apr 2019 22:59:49 +0000
Message-ID: <57328.c481471051@nixpkgs.nixlore.dev>
In-Reply-To: <57328@nixpkgs.nixlore.dev>
References: <57328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57328#issuecomment-481471051
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zookatron 

> It's unable to make any connections to MySQL servers if you don't have `gnome3.gnome-keyring` service activated due to the error "The name org.freedesktop.secrets was not provided by any .service files".

I would expect KWallet to provide this interface but for some reason it does not?

> I don't know if NixOS has any concept or packages that rely on other services being installed to run properly because they need to talk to them via DBus, or if there's some way this should be documented.

Yeah, this is a common issue (especially with dconf). Unfortunately there is currently no such mechanism. I would like something like described in https://github.com/NixOS/nixpkgs/issues/52777#issuecomment-449866799

> It also seems to be hard-coded into using the Adwaita GTK theme instead of whatever GTK theme is set by `kde-gtk-config`. I even tried setting GTK override env vars like `GTK_THEME` and it didn't seem to have any effect. It keeps generating errors like "Error loading theme icon 'window-close' for stock: Icon 'window-close' not present in theme Adwaita". Unfortunately I don't know enough about GTK to diagnose exactly what is causing this.

That is a problem with icon theme, not GTK theme. There is currently not a consensus how to best solve this (see discussion in https://github.com/NixOS/nixpkgs/pull/43150#issuecomment-450056204 for details). Installing `gnome3.adwaita-icon-theme` should work.
