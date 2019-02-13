From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-documents: 3.30.0 -> 3.30.1
Date: Wed, 13 Feb 2019 22:49:21 +0000
Message-ID: <55611.rc256623647@nixpkgs.nixlore.dev>
In-Reply-To: <55611.rc255827472@nixpkgs.nixlore.dev>
References: <55611@nixpkgs.nixlore.dev> <55611.rc255827472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55611#discussion_r256623647
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gnome-documents/no-network-option.patch b/pkgs/desktops/gnome-3/apps/gnome-documents/no-network-option.patch
> @@ -0,0 +1,21 @@
> [...]
> +--- a/meson.build
> ++++ b/meson.build
> +@@ -30,7 +30,7 @@ documents_pkglibdir = join_paths(documents_libdir, meson.project_name())
> +
> + documents_schemadir = join_paths(documents_datadir, 'glib-2.0', 'schemas')
> +
> +-if not get_option('buildtype').contains('plain')
> ++if not get_option('no_network')

> Does the command really fetch HEAD? That sounds like a very bad idea.

No :smile:.
git submodule ui changes too much in my head.

Ahh now I found why they did this

> https://gitlab.gnome.org/GNOME/gnome-photos/merge_requests/59
>  My understanding is that it ensures that the contents
>  of subprojects/foo to match whatever is committed into Git.

> Say I have a stale checkout of a project, with a stale submodule
>      checkout, on some computer.

> Now, in the meantime, the submodule was updated and committed
      into Git from elsewhere.

> When I come back to the stale checkout and do 'git fetch origin
      && git rebase origin/master', and do a build, I want the contents of
      submodule/foo to get force-updated to match Gwhat's known to it as part
      of the build.

And meson won't update this once it's fetched.

All of this for:

> My main objective was to avoid the manual
intervention, so that I don't mistakenly release broken tarballs and such.

No point really arguing that. I think just checking if git exists would be better, i.e buildtype plain doesn't make sense for this.
