From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] i3-wk-switch: init at 484f840
Date: Mon, 05 Mar 2018 23:45:23 +0000
Message-ID: <36363.rc172367668@nixpkgs.nixlore.dev>
In-Reply-To: <36363.patch.eba94285a365@nixpkgs.nixlore.dev>
References: <36363@nixpkgs.nixlore.dev> <36363.patch.eba94285a365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36363#discussion_r172367668
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/wk-switch.nix b/pkgs/applications/window-managers/i3/wk-switch.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub, python2Packages }:
> +
> +let
> +  pkgName = "i3-wk-switch";
> +in
> +python2Packages.buildPythonApplication rec {
> +  name = "${pkgName}-${version}";

Instead of the hash, please instead  use the date of the commit.
