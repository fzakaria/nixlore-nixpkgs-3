From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] charles: init at 4.2.6
Date: Sat, 14 Jul 2018 06:17:49 +0000
Message-ID: <43502.rc202507555@nixpkgs.nixlore.dev>
In-Reply-To: <43502.patch.d21216076254@nixpkgs.nixlore.dev>
References: <43502@nixpkgs.nixlore.dev> <43502.patch.d21216076254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43502#discussion_r202507555
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    #!${stdenv.shell}
> +
> +    ${jre}/bin/java -Xmx1024M -Dcharles.config="~/.charles.config" -Djava.library.path="$out/lib" -jar $out/lib/charles.jar $*
> +    EOF
> +
> +    chmod +x $out/bin/charles
> +
> +    for fn in lib/*.jar; do

done
