From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-wm: fix paths related to plugins and desktop files
Date: Fri, 10 May 2019 22:23:11 +0000
Message-ID: <59940.c491446753@nixpkgs.nixlore.dev>
In-Reply-To: <59940@nixpkgs.nixlore.dev>
References: <59940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59940#issuecomment-491446753
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am removing the `deepin-wm.plugins-dir.patch` from this PR, and keeping its contents in this comment, case it is needed later on.
``` patch
From 028f9214a251741df89b56836fa4e8efd16c8cb2 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Jos=C3=A9=20Romildo=20Malaquias?= <malaquias@gmail.com>
Date: Fri, 19 Apr 2019 23:56:33 -0300
Subject: [PATCH] deepin.deepin-wm: set plugin dir from environment variable

---
 src/PluginManager.vala | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/src/PluginManager.vala b/src/PluginManager.vala
index 9ff8856..f9ac214 100644
--- a/src/PluginManager.vala
+++ b/src/PluginManager.vala
@@ -58,7 +58,11 @@ namespace Gala
 				return;
 			}
 
-			plugin_dir = File.new_for_path (Config.PLUGINDIR);
+                        string? plugin_dir_name = GLib.Environment.get_variable ("DEEPIN_WM_PLUGINS_DIR");
+                        if (plugin_dir_name == null || plugin_dir_name == "")
+                        	plugin_dir_name = Config.PLUGINDIR;
+			debug ("Plugin dir: %s", plugin_dir_name);
+			plugin_dir = File.new_for_path (plugin_dir_name);
 			if (!plugin_dir.query_exists ())
 				return;
 
-- 
2.21.0
```
