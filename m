From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: Add variable for overriding schemas
Date: Fri, 24 Nov 2017 19:07:33 +0000
Message-ID: <31683.rc153018693@nixpkgs.nixlore.dev>
In-Reply-To: <31683.rc152898559@nixpkgs.nixlore.dev>
References: <31683@nixpkgs.nixlore.dev> <31683.rc152898559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31683#discussion_r153018693
X-GitHub-Login: 7c6f434c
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

I expect this option to be used to add and not override anything, so I would use something like `NIX_GSETTINGS_SCHEMA_DIR`.

I am not convinced, but I agree it is not worth further bikeshedding. The change looks good in general.
