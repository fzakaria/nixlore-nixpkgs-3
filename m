From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.switcher: init at 26
Date: Sun, 05 Apr 2020 17:14:48 +0000
Message-ID: <81522.rc403730723@nixpkgs.nixlore.dev>
In-Reply-To: <81522.patch.824ebe0fb8b6@nixpkgs.nixlore.dev>
References: <81522@nixpkgs.nixlore.dev> <81522.patch.824ebe0fb8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81522#discussion_r403730723
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/switcher/default.nix b/pkgs/desktops/gnome-3/extensions/switcher/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "switcher";
> +    rev = "b707bdfcfaac9bf6e73e162ab75b871eb920ae41";
> +    sha256 = "1hx078w8mzaflwk8kd7s8np4041mbgca86rg7iyb9g8wbrbb0nzv";
> +  };
> +
> +  uuid = "switcher@landau.fi";
> +
> +  nativeBuildInputs = [ glib ];

Is this used for anything? The git repo comes with compiled schemas, so there's no need for `glib-compile-schemas` at least.
