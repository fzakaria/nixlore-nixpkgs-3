From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedesktop modules: init
Date: Wed, 15 Aug 2018 18:31:02 +0000
Message-ID: <45058.rc210364797@nixpkgs.nixlore.dev>
In-Reply-To: <45058.patch.854ebed7893b@nixpkgs.nixlore.dev>
References: <45058@nixpkgs.nixlore.dev> <45058.patch.854ebed7893b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45058#discussion_r210364797
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -132,28 +133,15 @@ in
>        # outputs TODO: note that the tools will often not be linked by default
>        postBuild =
>          ''
> -          if [ -x $out/bin/update-mime-database -a -w $out/share/mime ]; then
> -              XDG_DATA_DIRS=$out/share $out/bin/update-mime-database -V $out/share/mime > /dev/null
> -          fi
> -
>            if [ -x $out/bin/gtk-update-icon-cache -a -f $out/share/icons/hicolor/index.theme ]; then

This should probably be moved to `xdg.icons`
