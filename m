From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Sat, 04 May 2019 14:51:44 +0000
Message-ID: <60198.rc280984297@nixpkgs.nixlore.dev>
In-Reply-To: <60198.patch.b85ccbac5473@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev> <60198.patch.b85ccbac5473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#discussion_r280984297
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygtk/default.nix b/pkgs/development/python-modules/pygtk/default.nix
> @@ -50,6 +48,20 @@ buildPythonPackage rec {
> [...]
> +    updateScript = gnome3.updateScript {
> +      packageName = pname;
> +      attrPath = "pythonPackages.pygtk";
> +    };
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Python package which provides bindings for GObject based libraries such as GTK, GStreamer, WebKitGTK, GLib, GIO and many more";

pygobject is a successor project, pygtk only provided bindings for GTK 2.
