From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qgnomeplatform requires gsettings-desktop-schemas
Date: Mon, 23 Mar 2020 20:57:02 +0000
Message-ID: <81866.c602851994@nixpkgs.nixlore.dev>
In-Reply-To: <81866@nixpkgs.nixlore.dev>
References: <81866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81866#issuecomment-602851994
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it wants the gnome hints which requires gsettings-desktop-schemas https://github.com/FedoraQt/QGnomePlatform/blob/a4a5788e754c0d55980454a60a04963a2ca31aa6/common/gnomehintssettings.cpp#L83. We can do a hardcode-gsettings patch like https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glib-networking/hardcode-gsettings.patch, to make it depend on gsettings-desktop-schemas since we can't wrap it.
The issue doesn't appear in gnome because the global environment will have gsettings-desktop-schemas. @lovesegfault You use sway right? Even there these should be available...
