From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos 15.09 regression - Mousepad exponential stdout as function of instance count
Date: Thu, 21 Apr 2016 03:08:23 +0000
Message-ID: <14862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14862
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Starting with _nixos 15.09_, when executing `mousepad` from the terminal I
noticed that I was getting the following output (5 lines of output):

```
$ mousepad 

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:2633): GLib-CRITICAL **: g_variant_new_string: assertion 'string != NULL' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:2633): GLib-CRITICAL **: g_variant_new_string: assertion 'string != NULL' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed
```

When I launch another instance from another terminal, I now have the following
output in the first terminal (25 lines of output):

```
$ mousepad 

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:2633): GLib-CRITICAL **: g_variant_new_string: assertion 'string != NULL' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:2633): GLib-CRITICAL **: g_variant_new_string: assertion 'string != NULL' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:2633): GLib-CRITICAL **: g_variant_new_string: assertion 'string != NULL' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:2633): GLib-CRITICAL **: g_variant_new_string: assertion 'string != NULL' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_manager_get_scheme: assertion 'scheme_id != NULL' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:2633): GLib-CRITICAL **: g_variant_new_string: assertion 'string != NULL' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:2633): GLib-CRITICAL **: g_variant_new_string: assertion 'string != NULL' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_manager_get_scheme: assertion 'scheme_id != NULL' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:2633): GLib-CRITICAL **: g_variant_new_string: assertion 'string != NULL' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:2633): GLib-CRITICAL **: g_variant_new_string: assertion 'string != NULL' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_manager_get_scheme: assertion 'scheme_id != NULL' failed

(mousepad:2633): GtkSourceView-CRITICAL **: gtk_source_style_scheme_get_id: assertion 'GTK_IS_SOURCE_STYLE_SCHEME (scheme)' failed
```

At about 5 instances, it begins to take a noticeable amount of time before
your new instance appear.

At about 7-8 instances, its coffee time.

Was working well on _nixos 14.12_.

I got the same problem using _nixos 16.03_.
### Steps to reproduce
-  Open a terminal
-  `$ mousepad`.
-  Open another terminal
-  `$ mousepad` until the instance no longer appear immediatly as it is busy printing
  its output.
## Technical details
- System: nixos 16.03
- Nix version: irrelevant
- Nixpkgs version: latest of the nixos 16.03 branch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14862
