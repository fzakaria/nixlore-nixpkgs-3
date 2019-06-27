From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gtk3: 3.24.8 -> 3.24.10, meson!
Date: Thu, 27 Jun 2019 23:26:57 +0000
Message-ID: <63874.rc298406406@nixpkgs.nixlore.dev>
In-Reply-To: <63874.patch.7f0a46fe4a79@nixpkgs.nixlore.dev>
References: <63874@nixpkgs.nixlore.dev> <63874.patch.7f0a46fe4a79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63874#discussion_r298406406
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk+/gtk3-setup-hook.sh b/pkgs/development/libraries/gtk+/gtk3-setup-hook.sh
> @@ -0,0 +1,10 @@
> +fixupOutputHooks+=(_gtk3CleanComments)
> +
> +# Clean comments that link to generator of the file
> +_gtk3CleanComments() {

Needed to add this because of how this file is created with `post_install.py` it  causes a circular reference.
