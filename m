From: "marzipankaiser" <marzipankaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] caffeine-ng: use python3 and some other improvements
Date: Wed, 04 Sep 2019 13:52:29 +0000
Message-ID: <67894.rc320770737@nixpkgs.nixlore.dev>
In-Reply-To: <67894.rc319788927@nixpkgs.nixlore.dev>
References: <67894@nixpkgs.nixlore.dev> <67894.rc319788927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67894#discussion_r320770737
X-GitHub-Login: marzipankaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/caffeine-ng/default.nix b/pkgs/tools/X11/caffeine-ng/default.nix
> @@ -1,23 +1,25 @@
> [...]
>      inherit pname version;
>      sha256="05k8smjlfjcccgmp8qi04l7106k46fs4p8fl5bdqqjwv6pwl7y4w";
>    };
>  
>    nativeBuildInputs = [ wrapGAppsHook glib ];
>    buildInputs = [ gdk-pixbuf gobject-introspection libnotify gtk3 ];
> -  pythonPath = with pythonPackages; [
> +  pythonPath = with python3Packages; [

As far as I understand from https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters the difference between `pythonPath` and `propagatedBuildInputs` is that `pythonPath` does not propagate dependencies. IMHO this is preferable here, since a dependency of a tray application does (read as: should) not care about accessing the dependencies of it directly.
