From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: Add variable for overriding schemas
Date: Fri, 24 Nov 2017 19:28:03 +0000
Message-ID: <31683.rc153020137@nixpkgs.nixlore.dev>
In-Reply-To: <31683.rc152898559@nixpkgs.nixlore.dev>
References: <31683@nixpkgs.nixlore.dev> <31683.rc152898559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31683#discussion_r153020137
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

Well, glib acts like if it traversed all the directories on the list and added the default values for each key described in the directory to a dictionary, but did not override the keys already in the dictionary – basically the first match is used, hence the override.
