From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rescuetime: 2.14.3.1 -> 2.14.5.2
Date: Fri, 11 Oct 2019 17:53:05 +0000
Message-ID: <70953.rc334106561@nixpkgs.nixlore.dev>
In-Reply-To: <70953.patch.b3f415d89898@nixpkgs.nixlore.dev>
References: <70953@nixpkgs.nixlore.dev> <70953.patch.b3f415d89898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70953#discussion_r334106561
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rescuetime/default.nix b/pkgs/applications/misc/rescuetime/default.nix
> @@ -1,19 +1,19 @@
> [...]
>      };
> -in stdenv.mkDerivation {
> +in mkDerivation {
>    # https://www.rescuetime.com/updates/linux_release_notes.html
> -  name = "rescuetime-2.14.3.1";
> +  name = "rescuetime-2.14.5.2";
>    inherit src;
>    buildInputs = [ dpkg makeWrapper ];

Can you remove `makeWrapper` here? It's not used.

And can we make `dpkg` in `nativeBuildInputs`?
