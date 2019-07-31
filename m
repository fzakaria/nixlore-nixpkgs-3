From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Flatpak updates
Date: Wed, 31 Jul 2019 09:55:27 +0000
Message-ID: <65291.rc309134632@nixpkgs.nixlore.dev>
In-Reply-To: <65291.rc309022191@nixpkgs.nixlore.dev>
References: <65291@nixpkgs.nixlore.dev> <65291.rc309022191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65291#discussion_r309134632
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmodulemd/dont-check-docs.patch b/pkgs/development/libraries/libmodulemd/dont-check-docs.patch
> @@ -0,0 +1,29 @@
> [...]
> +-  error('Missing documentation for GLib.')
> +-endif
> +-
> +-ret = run_command ([test, '-e', join_paths(glib_docpath, 'gobject/index.html')])
> +-if ret.returncode() != 0
> +-  error('Missing documentation for GObject.')
> +-endif
> ++# ret = run_command ([test, '-e', join_paths(glib_docpath, 'glib/index.html')])

This is a common pain point when I use DevHelp. We need to come up with a way to fill in the paths and disseminate it upstream.
