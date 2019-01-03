From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Thu, 03 Jan 2019 17:24:40 +0000
Message-ID: <53300.rc245072689@nixpkgs.nixlore.dev>
In-Reply-To: <53300.patch.1ae7384ddb34@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.patch.1ae7384ddb34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r245072689
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/mod.nix b/pkgs/games/openra/mod.nix
> @@ -0,0 +1,86 @@
> [...]
> +    }
> +    cp "$mod_icon" $(mkdirp $out/share/pixmaps)/openra-${mod.name}.png
> +
> +    for size in 16 32 48 64 128 256; do
> +      size=''${size}x''${size}
> +      cp packaging/linux/mod_''${size}.png $(mkdirp $out/share/icons/hicolor/''${size}/apps)/openra-${mod.name}.png
> +    done
> +  '';

Add `runHook postInstall`
