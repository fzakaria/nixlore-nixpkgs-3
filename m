From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscrabble: init at unstable-2019-03-11
Date: Fri, 29 Mar 2019 13:00:50 +0000
Message-ID: <44505.rc270397859@nixpkgs.nixlore.dev>
In-Reply-To: <44505.rc270396622@nixpkgs.nixlore.dev>
References: <44505@nixpkgs.nixlore.dev> <44505.rc270396622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44505#discussion_r270397859
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gscrabble/default.nix b/pkgs/games/gscrabble/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    gst-plugins-base gst-plugins-good gst-plugins-ugly gst-plugins-bad
> +    hicolor-icon-theme gnome3.adwaita-icon-theme
> +  ];
> +
> +  nativeBuildInputs = [
> +    gtk3
> +    python3
> +    gobjectIntrospection # populate GI_TYPELIB_PATH

should not changed anything since top-level/aliases.nix:  gobjectIntrospection = gobject-introspection; # added 2018-12-02

Did it solved your GI issue ?
