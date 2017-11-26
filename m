From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: make GTK depend on gsettings_desktop_schemas
Date: Sun, 26 Nov 2017 13:23:30 +0000
Message-ID: <31891.c347008398@nixpkgs.nixlore.dev>
In-Reply-To: <31891@nixpkgs.nixlore.dev>
References: <31891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31891#issuecomment-347008398
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej As described in the [issue](https://github.com/NixOS/nixpkgs/issues/31293), GSettings is required when running on Wayland. We could apply the patch from the [upstream bug](https://bugzilla.gnome.org/show_bug.cgi?id=790201) but it would still not work while applications depend on dconf – we would also need to fix https://github.com/NixOS/nixpkgs/issues/11239 – and it still would not work for applications inherently require dconf (i.e. most gnome apps).
