From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add gnome3.gnome-builder
Date: Mon, 01 Jan 2018 23:42:28 +0000
Message-ID: <33270.c354685197@nixpkgs.nixlore.dev>
In-Reply-To: <33270@nixpkgs.nixlore.dev>
References: <33270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33270#issuecomment-354685197
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I didn't pick that version just yet since that involves bumping other gnome dependencies and just makes this change bigger. The difference in patch is probably trivial. So far I only see this chunk that doesn't apply:

```patch
--- src/plugins/meson/gbp-meson-pipeline-addin.c
+++ src/plugins/meson/gbp-meson-pipeline-addin.c
@@ -113,7 +113,7 @@
   parallel = ide_configuration_get_parallelism (config);

   if (NULL == (meson = ide_configuration_getenv (config, "MESON")))
-    meson = "meson";
+    meson = "/nix/store/jc8aybbzvvsgkmzqg4m6zypz8r1xb581-meson-0.44.0/bin/meson";

   /* Setup our meson configure stage. */
```
