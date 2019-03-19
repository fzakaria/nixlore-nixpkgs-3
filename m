From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: init at 4.4.0.r1
Date: Tue, 19 Mar 2019 03:25:04 +0000
Message-ID: <57859.rc266719344@nixpkgs.nixlore.dev>
In-Reply-To: <57859.rc266535855@nixpkgs.nixlore.dev>
References: <57859@nixpkgs.nixlore.dev> <57859.rc266535855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57859#discussion_r266719344
X-GitHub-Login: aaronjanse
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

Turns out that `versionNumber` isn't used anymore. I pushed a commit to simply use the version variable and not do anything else weird https://github.com/NixOS/nixpkgs/pull/57859/commits/38bf10adc6d2022741d2d77d35396bb06962d39f
