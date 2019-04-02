From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Tue, 02 Apr 2019 19:45:05 +0000
Message-ID: <57027.rc271467161@nixpkgs.nixlore.dev>
In-Reply-To: <57027.rc270690133@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.rc270690133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r271467161
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/mutter/default.nix b/pkgs/desktops/gnome-3/core/mutter/default.nix
> @@ -1,56 +1,59 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    ${glib.dev}/bin/glib-compile-schemas "$out/share/glib-2.0/schemas"
> +  '';
> +
>    preFixup = ''
>      wrapProgram "$out/bin/mutter" \

I guess refactors like these would be a good place to introduce it.
