From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Mon, 13 Jul 2020 14:20:06 +0000
Message-ID: <83021.rc453684673@nixpkgs.nixlore.dev>
In-Reply-To: <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r453684673
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcstar/default.nix b/pkgs/applications/misc/gcstar/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    patchShebangs bin/gcstar
> +    patchShebangs ./install
> +
> +    wrapProgram $out/bin/gcstar --prefix PERL5LIB : $PERL5LIB
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://gitlab.com/Kerenoc/GCstar;

Unquoted URLs are being phased out: https://github.com/NixOS/rfcs/pull/45
