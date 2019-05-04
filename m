From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GNOME updates staging
Date: Sat, 04 May 2019 15:43:02 +0000
Message-ID: <60906.rc280985856@nixpkgs.nixlore.dev>
In-Reply-To: <60906.rc280969919@nixpkgs.nixlore.dev>
References: <60906@nixpkgs.nixlore.dev> <60906.rc280969919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60906#discussion_r280985856
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -141,6 +141,7 @@ _multioutDocs() {
>      moveToOutput share/doc "${!outputDoc}"
>      moveToOutput share/gtk-doc "${!outputDevdoc}"
>      moveToOutput share/devhelp/books "${!outputDevdoc}"
> +    moveToOutput share/devhelp/references "${!outputDevdoc}"

I don't and it really kinda confused me because [`folks` installs there](https://gitlab.gnome.org/GNOME/folks/blob/master/docs/devhelp/meson.build#L19) so I assumed, even though I read the devhelp docs and it wasn't there, that perhaps it would use it?

Now that I think about it, it's probably a bug in folks. (also their [gtk-docs stuff](https://gitlab.gnome.org/GNOME/folks/blob/master/docs/meson.build#L68) doesn't seem to be working)
