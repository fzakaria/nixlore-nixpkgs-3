From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_gtranslator:_3.32.1_=E2=86=92_3.34.0?=
Date: Mon, 28 Oct 2019 02:26:39 +0000
Message-ID: <72134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72134
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is like ton of warnings:

```
(gtranslator:635): GtkSourceView-CRITICAL **: 03:25:48.702: gtk_source_buffer_new_with_language: assertion 'GTK_SOURCE_IS_LANGUAGE (language)' failed

(gtranslator:635): GtkSourceView-CRITICAL **: 03:25:48.702: gtk_source_buffer_set_highlight_syntax: assertion 'GTK_SOURCE_IS_BUFFER (buffer)' failed

(gtranslator:635): GtkSourceView-WARNING **: 03:25:48.702: Failed to load '/nix/store/b3ksa6kz93q8ymbl0ipba5aji4wvvjaz-gtranslator-3.34.0/share/gtranslator/sourceview/gtranslator.lang': could not find the RelaxNG schema file
```

most likely caused by this weird thing:

https://gitlab.gnome.org/GNOME/gtranslator/commit/11b7fb5a7ac361133f7c895b74a083f4925131a6#526d558dcb822f9947243577ed64fa2c60980044_346_349

but it appears to work otherwise.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72134
base-commit: 17b02efd1bdf911914f4799bf3530c8ed3e9b878
