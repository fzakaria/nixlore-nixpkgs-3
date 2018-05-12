From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde-gtk-config: GLib-GIO-ERROR **: No GSettings schemas are installed on the system
Date: Sat, 12 May 2018 21:33:43 +0000
Message-ID: <38919.c388584563@nixpkgs.nixlore.dev>
In-Reply-To: <38919@nixpkgs.nixlore.dev>
References: <38919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38919#issuecomment-388584563
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That package does not contain anything which can be wrapped. We would have to include `kde-gtk-config` into `systemsettings` and then wrap that so that everyone using KDE pulls in GTK. Or ask whoever wrote `wrapGAppsHook` to make it act differently.
