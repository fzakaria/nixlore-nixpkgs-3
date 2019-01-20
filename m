From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Sun, 20 Jan 2019 07:39:11 +0000
Message-ID: <48637.rc249267856@nixpkgs.nixlore.dev>
In-Reply-To: <48637.patch.6de386e86e09@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.patch.6de386e86e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r249267856
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/evolution-data-server/hardcode-gsettings.patch b/pkgs/desktops/gnome-3/core/evolution-data-server/hardcode-gsettings.patch
> @@ -0,0 +1,36 @@
> [...]
> + 	GSettings *settings;
> + 
> + 	gboolean initialized;
> +@@ -1339,7 +1341,11 @@ source_registry_dispose (GObject *object)
> + 	if (priv->settings != NULL) {
> + 		g_signal_handlers_disconnect_by_data (priv->settings, object);
> + 		g_object_unref (priv->settings);
> ++		g_object_unref (priv->schema);

Should be `g_settings_schema_source_unref` and `g_settings_schema_unref`, these are not `GObject`s.
