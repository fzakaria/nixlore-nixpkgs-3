From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: Add variable for overriding schemas
Date: Fri, 24 Nov 2017 11:54:08 +0000
Message-ID: <31683.rc152953967@nixpkgs.nixlore.dev>
In-Reply-To: <31683.rc152898559@nixpkgs.nixlore.dev>
References: <31683@nixpkgs.nixlore.dev> <31683.rc152898559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31683#discussion_r152953967
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/schema-override-variable.patch b/pkgs/development/libraries/glib/schema-override-variable.patch
> @@ -0,0 +1,12 @@
> [...]
> ++++ b/gio/gsettingsschema.c
> +@@ -352,6 +352,9 @@
> + 
> +       try_prepend_data_dir (g_get_user_data_dir ());
> + 
> ++      if ((path = g_getenv ("NIX_GSETTINGS_OVERRIDES_DIR")) != NULL)
> ++        try_prepend_dir (path);
> ++

I assumed the `GSETTINGS_SCHEMA_DIR` is for debugging, which is why I made kept it the highest priority. I named it overrides since its purpose is to load defaults overridden by the `gnome3` NixOS module.
