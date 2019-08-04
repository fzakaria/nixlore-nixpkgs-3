From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Surf display kiosk session
Date: Sun, 04 Aug 2019 11:38:49 +0000
Message-ID: <65860.rc310383183@nixpkgs.nixlore.dev>
In-Reply-To: <65860.rc310381908@nixpkgs.nixlore.dev>
References: <65860@nixpkgs.nixlore.dev> <65860.rc310381908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65860#discussion_r310383183
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/surf-display/default.nix b/pkgs/desktops/surf-display/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +    patchShebangs $out/bin/surf-display
> +    wrapProgram $out/bin/surf-display \
> +       --prefix PATH ':' ${stdenv.lib.makeBinPath buildInputs}
> +  '';
> +  buildPhase = "make man";
> +
> +  installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];

glanced at the makefile, have you tried setting `PREFIX` as a `makeFlags`?
