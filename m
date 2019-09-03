From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] caffeine-ng: use python3 and some other improvements
Date: Tue, 03 Sep 2019 00:28:14 +0000
Message-ID: <67894.rc320058917@nixpkgs.nixlore.dev>
In-Reply-To: <67894.rc319788927@nixpkgs.nixlore.dev>
References: <67894@nixpkgs.nixlore.dev> <67894.rc319788927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67894#discussion_r320058917
X-GitHub-Login: flokli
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

I don't understand why `pythonPath` is set here - I'd put most of these dependencies inside `propagatedBuildInputs` as described in https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#handling-dependencies, except `setuptools` `setuptools_scm` `wheel`, I'm not sure if those are needed at all.
