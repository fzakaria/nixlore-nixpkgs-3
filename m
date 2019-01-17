From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 05:57:16 +0000
Message-ID: <48637.rc248546646@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248536678@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248536678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248546646
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/desktop/gala/plugins-dir.patch b/pkgs/desktops/elementary/desktop/gala/plugins-dir.patch
> @@ -0,0 +1,22 @@
> [...]
> +--- a/meson.build
> ++++ b/meson.build
> +@@ -38,7 +38,7 @@ conf.set_quoted('PACKAGE_VERSION', gala_version)
> + conf.set_quoted('DATADIR', data_dir)
> + conf.set_quoted('PKGDATADIR', pkgdata_dir)
> + conf.set_quoted('PKGLIBDIR', pkglib_dir)
> +-conf.set_quoted('PLUGINSDIR', plugins_dir)
> ++conf.set_quoted('PLUGINSDIR',  '/var/run/current-system/sw/lib/gala/plugins')

Either way, it should be

```suggestion
+conf.set_quoted('PLUGINSDIR',  '/run/current-system/sw/lib/gala/plugins')
```
