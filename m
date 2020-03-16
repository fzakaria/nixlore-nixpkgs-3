From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] libnma: init at 1.8.28
Date: Mon, 16 Mar 2020 14:34:28 +0000
Message-ID: <82699.rc393071133@nixpkgs.nixlore.dev>
In-Reply-To: <82699.patch.2b77be7cd7c8@nixpkgs.nixlore.dev>
References: <82699@nixpkgs.nixlore.dev> <82699.patch.2b77be7cd7c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82699#discussion_r393071133
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/libnma/hardcode-gsettings.patch b/pkgs/tools/networking/network-manager/libnma/hardcode-gsettings.patch
> @@ -1,32 +1,28 @@
> [...]
> -+	g_settings_schema_source_unref (schema_source);
>  +
> + 	uuid = nm_connection_get_uuid (connection);
> + 	g_return_val_if_fail (uuid && *uuid, NULL);
> +
>   	path = g_strdup_printf ("/org/gnome/nm-applet/eap/%s/", uuid);
>  -	settings = g_settings_new_with_path ("org.gnome.nm-applet.eap", path);
>  -	g_free (path);

I think it makes more sense to keep the original manual free here and drop the autofree macro as to minimize the code change.
