From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnome3.evolution-data-server: Hardcode more GSettings schemas
Date: Mon, 12 Aug 2019 14:50:12 +0000
Message-ID: <66531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66531
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Geary crashes for me with

```
![???] 11:06:53 1.424732 GLib-GIO: Settings schema 'org.gnome.evolution-data-server.addressbook' is not installed
fish: “geary” terminated by signal SIGTRAP (Trace or breakpoint trap)
```

I used [Coccinelle](http://coccinelle.lip6.fr/) to create a base patch:

`spatch --sp-file hardcode-gsettings.cocci --dir src/ --in-place`

```cocci
@@
expression GSETTINGS_SCHEMA;
expression settings;
@@
- settings = g_settings_new (GSETTINGS_SCHEMA);
+ GSettingsSchemaSource *schema_source;
+ schema_source = g_settings_schema_source_new_from_directory ("@ESD_GSETTINGS_PATH@",  g_settings_schema_source_get_default (), TRUE, NULL);
+ GSettingsSchema *schema;
+ schema = g_settings_schema_source_lookup (schema_source, GSETTINGS_SCHEMA, FALSE);
+ settings = g_settings_new_full (schema, NULL, NULL);
+ g_settings_schema_source_unref (schema_source);
+ g_settings_schema_unref (schema);
```

and then manually fixed the conflict & gsettings-desktop-schemas path.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66531
base-commit: 4d7465126febf5cddc399860ba755eaaf0f51c65
