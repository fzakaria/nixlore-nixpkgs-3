From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add mill build tool
Date: Tue, 27 Nov 2018 12:53:20 +0000
Message-ID: <51110.rc236649367@nixpkgs.nixlore.dev>
In-Reply-To: <51110.patch.5c51ed9e1d27@nixpkgs.nixlore.dev>
References: <51110@nixpkgs.nixlore.dev> <51110.patch.5c51ed9e1d27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51110#discussion_r236649367
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  buildInputs = [ makeWrapper gnused ] ;
> +   phases = "installPhase";
> +   installPhase = ''
> +    mkdir -p $out/bin
> +    cp ${src} $out/bin/mill
> +    chmod +x $out/bin/mill
> +    ${gnused}/bin/sed -i '0,/java/{s|java|${jre}/bin/java|}' $out/bin/mill
> +    ${gnused}/bin/sed -i '0,/mill.MillMain/{s|mill.MillMain|mill.MillMain --no-remote-logging|}' $out/bin/mill

Do you need to manually do gnused like this? It should be in stdenv, shouldn't it?
