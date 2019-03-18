From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Mon, 18 Mar 2019 14:53:59 +0000
Message-ID: <57027.rc266479605@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r266479605
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gpaste/fix-paths.patch b/pkgs/desktops/gnome-3/misc/gpaste/fix-paths.patch
> @@ -44,7 +44,7 @@
>   g_paste_settings_init (GPasteSettings *self)
>   {
>       GPasteSettingsPrivate *priv = g_paste_settings_get_instance_private (self);
> --    GSettings *settings = priv->settings = g_settings_new (G_PASTE_SETTINGS_NAME);
> +-    GSettings *settings = priv->settings = create_g_settings ();

Perhaps we should patch it here so people can use the file storage if they want:

https://github.com/Keruspe/GPaste/blob/53273955a754e17abb779e00e07d991cacf53c4a/src/libgpaste/settings/gpaste-settings.c#L1016
