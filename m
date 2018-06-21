From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gnome-latex: init at 3.28.1
Date: Thu, 21 Jun 2018 14:01:01 +0000
Message-ID: <42325.rc197143892@nixpkgs.nixlore.dev>
In-Reply-To: <42325.patch.6f831a7ab486@nixpkgs.nixlore.dev>
References: <42325@nixpkgs.nixlore.dev> <42325.patch.6f831a7ab486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42325#discussion_r197143892
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amtk/default.nix b/pkgs/development/libraries/amtk/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  #   (./test-action-info-store:12578): Gtk-WARNING **: 12:30:20.100: cannot open display:
> +  #   FAIL test-action-info-store (exit status: 133)
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://wiki.gnome.org/Projects/Amtk;
> +    description = "Actions, Menus and Toolbars Kit for GTK+ applications";
> +    maintainers = [ maintainers.manveru ];
> +    license = licenses.lgpl21;

That would be lgpl21Plus: https://gitlab.gnome.org/GNOME/amtk/blob/master/amtk/amtk-action-map.c#L8
The COPYING file usually contains only the text of the lower bound, since including the text of later versions is not possible.
