From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] clementine-qt5: init at 1.3.1 - call for testers
Date: Sun, 12 Feb 2017 16:05:24 +0000
Message-ID: <22366.rc100696349@nixpkgs.nixlore.dev>
In-Reply-To: <22366.r21410730@nixpkgs.nixlore.dev>
References: <22366@nixpkgs.nixlore.dev> <22366.r21410730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22366#discussion_r100696349
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clementine/qt5.nix b/pkgs/applications/audio/clementine/qt5.nix
> @@ -0,0 +1,139 @@
> [...]
> +
> +in
> +
> +with stdenv.lib;
> +
> +runCommand "clementine-${version}" {
> +  inherit free blob;
> +  buildInputs = [ makeWrapper ] ++ gst_plugins; # for the setup-hooks

This should use `makeQtWrapper` here and below. Since it has KDE 5 dependencies, you also need `ecm` here for the setup hooks.
