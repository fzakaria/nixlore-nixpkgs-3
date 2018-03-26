From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon-terminal: fixes "Using the 'memory' GSettings backend" issue
Date: Mon, 26 Mar 2018 22:38:22 +0000
Message-ID: <37896.rc177256469@nixpkgs.nixlore.dev>
In-Reply-To: <37896.patch.64340f42c1a1@nixpkgs.nixlore.dev>
References: <37896@nixpkgs.nixlore.dev> <37896.patch.64340f42c1a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37896#discussion_r177256469
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/pantheon-terminal/default.nix b/pkgs/desktops/pantheon/apps/pantheon-terminal/default.nix
> @@ -16,7 +16,8 @@ stdenv.mkDerivation rec {
>    preFixup = ''
>      for f in $out/bin/*; do
>        wrapProgram $f \
> -        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$XDG_ICON_DIRS:$out/share"

Could you use `wrapGAppsHook` instead?
