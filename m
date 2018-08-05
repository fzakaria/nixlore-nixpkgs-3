From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add gnome wayland support
Date: Sun, 05 Aug 2018 11:15:37 +0000
Message-ID: <44497.rc207732820@nixpkgs.nixlore.dev>
In-Reply-To: <44497.patch.d54bfa8f4114@nixpkgs.nixlore.dev>
References: <44497@nixpkgs.nixlore.dev> <44497.patch.d54bfa8f4114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44497#discussion_r207732820
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-session/fix-paths.patch b/pkgs/desktops/gnome-3/core/gnome-session/fix-paths.patch
> @@ -20,3 +36,42 @@
> [...]
> +--- a/gnome-session/gsm-manager.c
> ++++ b/gnome-session/gsm-manager.c
> +@@ -3192,7 +3192,9 @@ gsm_manager_init (GsmManager *manager)
> + 
> +         manager->priv = GSM_MANAGER_GET_PRIVATE (manager);
> + 
> +-        manager->priv->settings = g_settings_new (GSM_MANAGER_SCHEMA);
> ++        GSettingsSchemaSource *schema_source = g_settings_schema_source_new_from_directory("@gschemasCompiled@", NULL, FALSE, NULL);

`GSettingsSchemaSource` and `GSettingsSchema` need to be freed using [`g_settings_schema_source_unref`](https://developer.gnome.org/gio/stable/gio-GSettingsSchema-GSettingsSchemaSource.html#g-settings-schema-source-unref) and [`g_settings_schema_unref`](https://developer.gnome.org/gio/stable/gio-GSettingsSchema-GSettingsSchemaSource.html#g-settings-schema-unref) respectively.
