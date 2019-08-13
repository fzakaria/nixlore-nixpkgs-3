From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System-wide gsettings override do not work in gnome3
Date: Tue, 13 Aug 2019 16:00:29 +0000
Message-ID: <66554.c520897373@nixpkgs.nixlore.dev>
In-Reply-To: <66554@nixpkgs.nixlore.dev>
References: <66554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66554#issuecomment-520897373
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`extraGSettingsOverrides` option relies on [GSettings overrides](https://help.gnome.org/admin/system-admin-guide/unstable/overrides.html.en) mechanism, therefore only overrides default values. Once a configuration value is set, the value declared in `extraGSettingsOverrides` no longer applies.

`gnome-settings-daemon` reads the default value of `org.gnome.desktop.input-source.sources` listed in the schema and sets the current value to that when no value is set in the configuration database at login.

If you call `gsettings reset org.gnome.desktop.input-sources sources` and re-login, you will get the correct language settings.

For a proper configuration, we need https://github.com/NixOS/nixpkgs/issues/54150.

As for the `root` user, GSettings use dconf backend by default, which needs D-Bus. Though, it probably does not make sense to try to set the setting, as you are not supposed to run graphical environment as root.
