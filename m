From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpgtk: init at 5.7.4
Date: Wed, 17 Oct 2018 06:08:10 +0000
Message-ID: <48270.rc225789789@nixpkgs.nixlore.dev>
In-Reply-To: <48270.rc224819924@nixpkgs.nixlore.dev>
References: <48270@nixpkgs.nixlore.dev> <48270.rc224819924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48270#discussion_r225789789
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/wpgtk/default.nix b/pkgs/tools/X11/wpgtk/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  propagatedBuildInputs = [
> +    wrapGAppsHook
> +    gtk3
> +    gobjectIntrospection
> +    gnome3.adwaita-icon-theme
> +    pythonEnv
> +    pywal
> +    feh

I added them to `buildInputs` respectively `pythonPath` and it worked when I tested it. `feh` is being used by the program on runtime and I tested that successfully (feh isn't installed in my environment). Can I assume that this is not an issue or is there a way to test it?
