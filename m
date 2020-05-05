From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: fix gtk wrapper
Date: Tue, 05 May 2020 19:49:21 +0000
Message-ID: <86960.rc420364999@nixpkgs.nixlore.dev>
In-Reply-To: <86960.rc420363099@nixpkgs.nixlore.dev>
References: <86960@nixpkgs.nixlore.dev> <86960.rc420363099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86960#discussion_r420364999
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -2,7 +2,7 @@
>  , sway-unwrapped, swaybg
>  , makeWrapper, symlinkJoin, writeShellScriptBin
>  , withBaseWrapper ? true, extraSessionCommands ? "", dbus
> -, withGtkWrapper ? false, wrapGAppsHook, gdk-pixbuf

Sway is built with `gdk-pixbuf`, I should add `librsvg` directly to the package not the wrapper, right ?
