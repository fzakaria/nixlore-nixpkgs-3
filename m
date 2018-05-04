From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutter: wrap `XDG_DATA_DIRS` with `hicolor-icon-theme`
Date: Fri, 04 May 2018 20:32:18 +0000
Message-ID: <39913.rc186213565@nixpkgs.nixlore.dev>
In-Reply-To: <39913.rc186205162@nixpkgs.nixlore.dev>
References: <39913@nixpkgs.nixlore.dev> <39913.rc186205162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39913#discussion_r186213565
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/shutter/default.nix b/pkgs/applications/graphics/shutter/default.nix
> @@ -29,6 +31,7 @@ stdenv.mkDerivation rec {
>      wrapProgram $out/bin/shutter \
>        --set PERL5LIB "${stdenv.lib.makePerlPath perlModules}" \
>        --prefix PATH : "${imagemagick.out}/bin" \
> +      --prefix XDG_DATA_DIRS : "${hicolor-icon-theme}/share" \

you're absolutely right, missed that, thanks!
