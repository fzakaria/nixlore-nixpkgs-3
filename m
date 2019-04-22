From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin.deepin-mutter: fix paths related to plugins and desktop files
Date: Mon, 22 Apr 2019 09:49:11 +0000
Message-ID: <59939.rc277252092@nixpkgs.nixlore.dev>
In-Reply-To: <59939.rc277189519@nixpkgs.nixlore.dev>
References: <59939@nixpkgs.nixlore.dev> <59939.rc277189519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59939#discussion_r277252092
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-mutter/deepin-mutter.plugins-dir.patch b/pkgs/desktops/deepin/deepin-mutter/deepin-mutter.plugins-dir.patch
> @@ -0,0 +1,34 @@
> +From ca79d214ae9845758a57d4b77a1bc7f478b531a3 Mon Sep 17 00:00:00 2001
> +From: =?UTF-8?q?Jos=C3=A9=20Romildo=20Malaquias?= <malaquias@gmail.com>
> +Date: Sat, 20 Apr 2019 00:28:47 -0300
> +Subject: [PATCH] Get plugins dir from environment variable

From the [README](https://github.com/linuxdeepin/deepin-mutter/blob/master/README.md):

> Description: Base window manager component for Deepin.
> [...]
> Mutter is extensible with plugins and supports numerous visual effects. For example, deepin-wm is written as a plugin to Mutter.
> 
> This project is a fork of Mutter to avoid DDE depending on GNOME with some special hacking work, include applying some patches, using the gsettings under com.deepin.wrap.gnome instead of org.gnome, etc.

Also I have found at [ARCHITECTURAL DESIGN](https://www.deepin.org/en/developer-community/architectural-design/)

> There are two window manager: deepin-metacity and deepin-wm, the system will automaticall choose depending on the hardware performance and display driver. deepin-metacity is a 2D window manager based on metacity for low configuration computer or without installing the proper display driver. It is low resource consumption and has bad animation effects. deepin-wm is a 3D window manager based on mutter and it's also the default window manager. It is suitable for proper display driver and high configuration computer with elegant animation effects
