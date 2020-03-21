From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Sat, 21 Mar 2020 01:14:06 +0000
Message-ID: <81079.rc395946848@nixpkgs.nixlore.dev>
In-Reply-To: <81079.rc395945411@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev> <81079.rc395945411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#discussion_r395946848
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/text-translator/default.nix b/pkgs/desktops/gnome-3/extensions/text-translator/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/gnome-shell/extensions/${uuid}
> +    cp -r . $out/share/gnome-shell/extensions/${uuid}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A text translator extension for GNOME Shell";
> +    license = licenses.unlicense;

[Unlicense](https://unlicense.org/) is a specific license. When no license is declared, it is considered All rights reserved by law and should use `licenses.unfree`.
