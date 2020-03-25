From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgnomeplatform: hardcode gsettings schemas
Date: Wed, 25 Mar 2020 01:54:09 +0000
Message-ID: <83245.rc397565531@nixpkgs.nixlore.dev>
In-Reply-To: <83245.rc396830504@nixpkgs.nixlore.dev>
References: <83245@nixpkgs.nixlore.dev> <83245.rc396830504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83245#discussion_r397565531
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch b/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch
> @@ -0,0 +1,33 @@
> [...]
> +     , m_usePortal(checkUsePortalSupport())
> +-    , m_gnomeDesktopSettings(g_settings_new("org.gnome.desktop.wm.preferences"))
> +-    , m_settings(g_settings_new("org.gnome.desktop.interface"))
> ++    , m_schema_source(g_settings_schema_source_new_from_directory("@gds_gsettings_path@", g_settings_schema_source_get_default(), true, NULL))
> ++    , m_gnomeDesktopSchema(g_settings_schema_source_lookup(m_schema_source, "org.gnome.desktop.wm.preferences", false))
> ++    , m_gnomeDesktopSettings(g_settings_new_full(m_gnomeDesktopSchema, NULL, NULL))
> ++    , m_settingsSchema(g_settings_schema_source_lookup(m_schema_source, "org.gnome.desktop.interface", false))
> ++    , m_settings(g_settings_new_full(m_settingsSchema, NULL, NULL))

Opened https://github.com/FedoraQt/QGnomePlatform/pull/57
