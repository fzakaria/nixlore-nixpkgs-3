From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Mon, 30 Jul 2018 23:20:57 +0000
Message-ID: <44217.rc206352498@nixpkgs.nixlore.dev>
In-Reply-To: <44217.rc206350838@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev> <44217.rc206350838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#discussion_r206352498
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-builder/python-libprefix.patch b/pkgs/applications/editors/gnome-builder/python-libprefix.patch
> @@ -0,0 +1,41 @@
> [...]
> ++++ gnome-builder-3.28.4/src/libide/meson.build	2018-07-29 15:36:43.237365710 -0700
> +@@ -161,6 +161,10 @@
> + endif
> + 
> + # We want to find the subdirectory to install our override into:
> ++python_libprefix = get_option('python_libprefix')
> ++if python_libprefix != ''
> ++  pygobject_override_dir = join_paths(get_option('libdir'), python_libprefix, 'site_packages', 'gi', 'overrides')

Um. That's true. Why did this work...?
