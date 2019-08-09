From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telega-server: init at 0.4.0
Date: Fri, 09 Aug 2019 16:10:58 +0000
Message-ID: <64977.rc312550251@nixpkgs.nixlore.dev>
In-Reply-To: <64977.patch.617b64ce76c7@nixpkgs.nixlore.dev>
References: <64977@nixpkgs.nixlore.dev> <64977.patch.617b64ce76c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64977#discussion_r312550251
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telega-server/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telega-server/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp telega-server $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Telega.el server part";

This description is confusing, what is this a part of?
And we shouldn't include the software's name in the description
(see `contributing.md`)
