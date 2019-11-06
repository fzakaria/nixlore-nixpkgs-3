From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jasmin: init at 2.4
Date: Wed, 06 Nov 2019 14:06:15 +0000
Message-ID: <72855.rc343111818@nixpkgs.nixlore.dev>
In-Reply-To: <72855.rc343088866@nixpkgs.nixlore.dev>
References: <72855@nixpkgs.nixlore.dev> <72855.rc343088866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72855#discussion_r343111818
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jasmin/default.nix b/pkgs/development/compilers/jasmin/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    install -Dm644 jasmin.jar $out/share/java/jasmin.jar
> +    mkdir -p $out/bin
> +    makeWrapper ${jre}/bin/java $out/bin/jasmin \
> +      --add-flags "-jar $out/share/java/jasmin.jar"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "an assembler for the Java Virtual Machine";

Fixed.
