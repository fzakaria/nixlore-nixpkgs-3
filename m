From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 with Wayland backend ignores options in settings.ini
Date: Mon, 20 Nov 2017 15:15:04 +0000
Message-ID: <31293.c345725458@nixpkgs.nixlore.dev>
In-Reply-To: <31293@nixpkgs.nixlore.dev>
References: <31293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31293#issuecomment-345725458
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the relevant settings are indeed inside `org.gnome.desktop.interface`. We could add `gsettings_desktop_schemas` as a dependency to `wrapGAppsHook`.
