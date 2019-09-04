From: "marzipankaiser" <marzipankaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] caffeine-ng: use python3 and some other improvements
Date: Wed, 04 Sep 2019 16:02:45 +0000
Message-ID: <67894.rc320844013@nixpkgs.nixlore.dev>
In-Reply-To: <67894.rc319788927@nixpkgs.nixlore.dev>
References: <67894@nixpkgs.nixlore.dev> <67894.rc319788927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67894#discussion_r320844013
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

There seems to have been discussion around the preferable behavior here, see e.g. https://gist.github.com/FRidh/c3e974e34eac738405af699786b462d5, #24128, #1819, #11423. This seems mostly non-active (i.e. pre-2017) but unresolved, that is, I could not find any results from this discussion.
A quick `grep`through nixpkgs seems to have an about 50-50-split between using `pythonPath` and `propagatedBuildInputs`. (for python applications that is)
I'd be happy to change `pythonPath` to `propagatedBuildInputs` if this is the preferred option, however, since I did not find a clear consensus, I would lean to leaving it as it is for now.
