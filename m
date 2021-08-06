From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 06 Aug 2021 07:24:44 +0000
Message-ID: <66415.rc684008759@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r684008759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/deliantra/deliantra-server.nix b/pkgs/games/deliantra/deliantra-server.nix
> @@ -0,0 +1,41 @@
> [...]
> +    wrapProgram $out/bin/cfutil --prefix PERL5LIB : $PERL5LIB
> +    wrapProgram $out/bin/deliantra-server --prefix PERL5LIB : $PERL5LIB
> +  '';
> +
> +  meta = with lib; {
> +    description = "Server for the Deliantra free MMORPG";
> +    homepage = "http://www.deliantra.net/";
> +    license = licenses.gpl2;

Do you know if the license is gpl2Only or gpl2Plus?
