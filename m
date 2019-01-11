From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Fri, 11 Jan 2019 21:17:30 +0000
Message-ID: <53695.rc247256139@nixpkgs.nixlore.dev>
In-Reply-To: <53695.rc247231506@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev> <53695.rc247231506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r247256139
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
> @@ -80,6 +89,58 @@ in stdenv.mkDerivation rec {
> [...]
> +      name = "gnome-flashback-${wmName}";
> +
> +      buildCommand = ''
> +        mkdir -p $out/libexec
> +        cat << EOF > $out/libexec/gnome-flashback-${wmName}
> +        #!${bash}/bin/sh
> +
> +        if [ -z \$XDG_CURRENT_DESKTOP ]; then

How would we put `$out` into it with `writeScript`?
