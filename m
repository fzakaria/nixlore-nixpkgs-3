From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Initial VDR integration
Date: Fri, 21 Dec 2018 13:10:43 +0000
Message-ID: <32050.rc243576823@nixpkgs.nixlore.dev>
In-Reply-To: <32050.patch.56f12a4b7096@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev> <32050.patch.56f12a4b7096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050#discussion_r243576823
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vdr/default.nix b/pkgs/applications/video/vdr/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  mkPlugin = name: stdenv.mkDerivation {
> +    name = "vdr-${name}-${version}";
> +    inherit (vdr) src;
> +    buildInputs = [ gettext vdr ];
> +    nativeBuildInputs = [ pkgconfig ];
> +    preConfigure = "cd PLUGINS/src/${name}";
> +    installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];

Usually this comes with its own set of problems using DESTDIR instead of PREFIX when it uses PREFIX somewhere in the source. What was the offending file that could that ignored PREFIX, when installing?
