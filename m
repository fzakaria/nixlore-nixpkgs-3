From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pango, pygtk: fixing up newer pango and pygtk
Date: Fri, 29 Nov 2019 01:16:15 +0000
Message-ID: <74282.rc351952725@nixpkgs.nixlore.dev>
In-Reply-To: <74282.patch.1a33f39d910b@nixpkgs.nixlore.dev>
References: <74282@nixpkgs.nixlore.dev> <74282.patch.1a33f39d910b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74282#discussion_r351952725
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygtk/default.nix b/pkgs/development/python-modules/pygtk/default.nix
> @@ -12,8 +12,22 @@ buildPythonPackage rec {
>      sha256 = "04k942gn8vl95kwf0qskkv6npclfm31d78ljkrkgyqxxcni1w76d";
>    };
>  
> +  patches = [
> +    # https://bugzilla.gnome.org/show_bug.cgi?id=660216 - fixes some memory leaks
> +    (fetchpatch {
> +      url = "https://src.fedoraproject.org/rpms/pygtk2/raw/93b36f49fdf19b3673c04f2f85310e88b1f0fcc6/f/0001-Fix-leaks-of-Pango-objects.patch";

The issue says it is https://gitlab.gnome.org/Archive/pygtk/commit/eca72baa5616fbe4dbebea43c7e5940847dc5ab8
