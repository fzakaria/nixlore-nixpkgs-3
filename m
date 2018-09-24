From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alloy: add alloy5 and take maintainership
Date: Mon, 24 Sep 2018 08:48:16 +0000
Message-ID: <47262.rc219764442@nixpkgs.nixlore.dev>
In-Reply-To: <47262.patch.460c015dee84@nixpkgs.nixlore.dev>
References: <47262@nixpkgs.nixlore.dev> <47262.patch.460c015dee84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47262#discussion_r219764442
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/alloy/default.nix b/pkgs/development/tools/alloy/default.nix
> @@ -1,58 +1,78 @@
> [...]
> +      #!${stdenv.shell}
> +      exec ${jre}/bin/java -jar $jar "\''${@}"
> +      EOF
> 
> -    install -Dm644 ${./icon.png} $out/share/pixmaps/alloy.png
> -    cp -r ${desktopItem}/share/applications $out/share
> -  '';
> +      install -Dm755 ${nameMajor} $out/bin/${nameMajor}

Use `makeWrapper` here as described in the java chapter of the nixpkgs manual.
