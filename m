From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-keysign: init at 1.0.1
Date: Thu, 07 Mar 2019 02:34:44 +0000
Message-ID: <57000.rc263217673@nixpkgs.nixlore.dev>
In-Reply-To: <57000.patch.ad72ce9c2ba6@nixpkgs.nixlore.dev>
References: <57000@nixpkgs.nixlore.dev> <57000.patch.ad72ce9c2ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57000#discussion_r263217673
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnome-keysign/default.nix b/pkgs/tools/security/gnome-keysign/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    gobject-introspection # TODO: move to nativeBuildInputs after https://github.com/NixOS/nixpkgs/issues/56943 is fixed
> +    # TODO: add avahi support
> +    gtk3 glib
> +    gst_all_1.gstreamer gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-bad # TODO: requires zbar https://github.com/NixOS/nixpkgs/pull/54398
> +  ];
> +  propagatedBuildInputs = with python3.pkgs; [
> +    lxml

I see `lxml` and `Babel` as `setup_requires`.
So wouldn't these be `nativeBuildInputs`?
