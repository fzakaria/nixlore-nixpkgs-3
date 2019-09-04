From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] glib-networking: clean up & add installed tests
Date: Wed, 04 Sep 2019 02:53:06 +0000
Message-ID: <67957.c527717467@nixpkgs.nixlore.dev>
In-Reply-To: <67957@nixpkgs.nixlore.dev>
References: <67957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67957#issuecomment-527717467
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I used [Coccinelle](http://coccinelle.lip6.fr/) to create a base patch here as well:

`spatch --sp-file hardcode-gsettings.cocci --dir proxy/ --in-place`

```cocci
@r1@
expression GSETTINGS_SCHEMA;
expression settings;
@@
- settings = g_settings_new (GSETTINGS_SCHEMA);
+ {
+ GSettingsSchemaSource *schema_source;
+ GSettingsSchema *schema;
+ schema_source = g_settings_schema_source_new_from_directory ("@gds_gsettings_path@",  g_settings_schema_source_get_default (), TRUE, NULL);
+ schema = g_settings_schema_source_lookup (schema_source, GSETTINGS_SCHEMA, FALSE);
+ settings = g_settings_new_full (schema, NULL, NULL);
+ g_settings_schema_source_unref (schema_source);
+ g_settings_schema_unref (schema);
+ }
```

Due to [this GLib bug](https://gitlab.gnome.org/GNOME/glib/issues/1884), I had to use a second patch:

```cocci
@r2@
expression CHILD_SCHEMA;
expression settings;
expression parent_settings;
@@
- settings = g_settings_get_child (parent_settings, CHILD_SCHEMA);
+ {
+ GSettingsSchemaSource *schema_source;
+ GSettingsSchema *schema;
+ schema_source = g_settings_schema_source_new_from_directory ("@gds_gsettings_path@", g_settings_schema_source_get_default (), TRUE, NULL);
+ schema = g_settings_schema_source_lookup (schema_source, CHILD_SCHEMA, FALSE);
+ settings = g_settings_new_full (schema, NULL, NULL);
+ g_settings_schema_source_unref (schema_source);
+ g_settings_schema_unref (schema);
+ }
```

and then had to modify the files with `sed -i 's/GNOME_PROXY_.*_CHILD_SCHEMA,/GNOME_PROXY_SETTINGS_SCHEMA "." \0/g' hardcode-gsettings.patch` because Coccinelle complained about parse error when I tried to build the child schema id directly in the cocci patch.
