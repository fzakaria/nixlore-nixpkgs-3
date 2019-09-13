From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-syzygy: init at 1.0.1
Date: Fri, 13 Sep 2019 21:13:47 +0000
Message-ID: <67353.rc324370725@nixpkgs.nixlore.dev>
In-Reply-To: <67353.patch.1477e101e346@nixpkgs.nixlore.dev>
References: <67353@nixpkgs.nixlore.dev> <67353.patch.1477e101e346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67353#discussion_r324370725
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/system-syzygy/default.nix b/pkgs/games/system-syzygy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    mkdir -p $out/share/applications
> +    substitute ${desktopFile}/share/applications/system-syzygy.desktop $out/share/applications/system-syzygy.desktop \
> +      --subst-var-by bin $out/bin/syzygy
> +  '';
> +
> +
> +  meta = with stdenv.lib; {
> +    description = "A puzzle game, in the style of Cliff Johnson's The Fool's Errand and 3 in Three, and of Andrew Plotkin's System's Twilight.";

I feel this description is too long
