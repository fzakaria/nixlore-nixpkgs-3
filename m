From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash-to-panel: init at v11
Date: Fri, 29 Dec 2017 18:42:43 +0000
Message-ID: <33177.rc159091641@nixpkgs.nixlore.dev>
In-Reply-To: <33177.patch.19175d4f7b4c@nixpkgs.nixlore.dev>
References: <33177@nixpkgs.nixlore.dev> <33177.patch.19175d4f7b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33177#discussion_r159091641
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/dash-to-panel/default.nix b/pkgs/desktops/gnome-3/extensions/dash-to-panel/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, glib, gettext }:
> +
> +stdenv.mkDerivation rec {
> +  name = "gnome-shell-dash-to-panel-${version}";
> +  version = "v11";

Minor thing: It's common practice in nix not to use a "v" before version numbers. You should move that to the `rev` attribute passed to `fetchFromGithub` as such:
`rev = "v${version}";`.
