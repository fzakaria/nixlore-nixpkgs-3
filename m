From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] libnma: init at 1.8.28
Date: Mon, 16 Mar 2020 12:34:42 +0000
Message-ID: <82699.rc392987782@nixpkgs.nixlore.dev>
In-Reply-To: <82699.rc392756343@nixpkgs.nixlore.dev>
References: <82699@nixpkgs.nixlore.dev> <82699.rc392756343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82699#discussion_r392987782
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/libnma/hardcode-gsettings.patch b/pkgs/tools/networking/network-manager/libnma/hardcode-gsettings.patch
> @@ -0,0 +1,31 @@
> [...]
> ++	g_autofree char *path = NULL;
> + 	const char *uuid;
> +
> + 	g_return_val_if_fail (connection, NULL);
> +
> ++	schema_source = g_settings_schema_source_new_from_directory ("@NM_APPLET_GSETTINGS@", g_settings_schema_source_get_default (), TRUE, NULL);
> ++	schema = g_settings_schema_source_lookup (schema_source, "org.gnome.nm-applet.eap", FALSE);
> ++	g_settings_schema_source_unref (schema_source);

Right, I made `schema_source` a `g_autoptr` and removed the unref, assumed that was the point.
