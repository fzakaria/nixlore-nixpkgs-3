From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Surf display kiosk session
Date: Sun, 04 Aug 2019 14:37:27 +0000
Message-ID: <65860.rc310390048@nixpkgs.nixlore.dev>
In-Reply-To: <65860.rc310384383@nixpkgs.nixlore.dev>
References: <65860@nixpkgs.nixlore.dev> <65860.rc310384383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65860#discussion_r310390048
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/surf-display/default.nix b/pkgs/desktops/surf-display/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    substituteInPlace $out/bin/surf-display --replace /usr/share $out/share
> +
> +    patchShebangs $out/bin/surf-display
> +    wrapProgram $out/bin/surf-display \
> +       --prefix PATH ':' ${stdenv.lib.makeBinPath buildInputs}
> +  '';
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

How does this make a difference? I've applied the change but I'm curious :)
