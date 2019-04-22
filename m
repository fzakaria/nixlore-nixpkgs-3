From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-wm: fix paths related to plugins and desktop files
Date: Mon, 22 Apr 2019 01:53:15 +0000
Message-ID: <59940.rc277190785@nixpkgs.nixlore.dev>
In-Reply-To: <59940@nixpkgs.nixlore.dev>
References: <59940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59940#discussion_r277190785
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-wm/deepin-wm.plugins-dir.patch b/pkgs/desktops/deepin/deepin-wm/deepin-wm.plugins-dir.patch
> @@ -0,0 +1,28 @@
> [...]
> +@@ -58,7 +58,10 @@ namespace Gala
> + 				return;
> + 			}
> +
> +-			plugin_dir = File.new_for_path (Config.PLUGINDIR);
> ++                        string? plugin_dir_name = GLib.Environment.get_variable ("DEEPIN_WM_PLUGINS_DIR");
> ++                        if (plugin_dir_name == null || plugin_dir_name == "")
> ++                        	plugin_dir_name = Config.PLUGINDIR;

Can you add `debug ();` messages?
So is `plugin_dir` set and its value or it's not and the value of `Config.PLUGINDIR`?
