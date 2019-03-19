From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: init at 4.4.0.r1
Date: Tue, 19 Mar 2019 03:12:02 +0000
Message-ID: <57859.rc266717304@nixpkgs.nixlore.dev>
In-Reply-To: <57859.rc266535855@nixpkgs.nixlore.dev>
References: <57859@nixpkgs.nixlore.dev> <57859.rc266535855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57859#discussion_r266717304
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
> @@ -0,0 +1,70 @@
> +{ stdenv, fetchurl, python27Packages,
> +  gnome3, gobjectIntrospection, wrapGAppsHook, gtk3, webkitgtk,
> +  libnotify, keybinder3, libappindicator, intltool, wmctrl }:
> +
> +python27Packages.buildPythonApplication rec  {
> +  pname = "ulauncher";
> +
> +  versionNumber = "4.3.2";

> Note that the number after r distinguishes different sequential releases.
https://github.com/Ulauncher/Ulauncher/releases

That is an interesting choice, I think we should keep it because of that.
It's an important part of the identifier.
