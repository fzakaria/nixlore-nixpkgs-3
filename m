From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] libnma: init at 1.8.28
Date: Mon, 16 Mar 2020 02:27:04 +0000
Message-ID: <82699.rc392756356@nixpkgs.nixlore.dev>
In-Reply-To: <82699.patch.2b77be7cd7c8@nixpkgs.nixlore.dev>
References: <82699@nixpkgs.nixlore.dev> <82699.patch.2b77be7cd7c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82699#discussion_r392756356
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/libnma/hardcode-gsettings.patch b/pkgs/tools/networking/network-manager/libnma/hardcode-gsettings.patch
> @@ -0,0 +1,31 @@
> [...]
> ++
> + 	uuid = nm_connection_get_uuid (connection);
> + 	g_return_val_if_fail (uuid && *uuid, NULL);
> +
> + 	path = g_strdup_printf ("/org/gnome/nm-applet/eap/%s/", uuid);
> +-	settings = g_settings_new_with_path ("org.gnome.nm-applet.eap", path);
> ++	settings = g_settings_new_full (schema, NULL, path);
> + 	g_free (path);

Double free.
