From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprcap: init at 1.5.1
Date: Wed, 30 Dec 2026 14:11:49 +0000
Message-ID: <508733.rc5098955380@nixpkgs.nixlore.dev>
In-Reply-To: <508733.rc3237359217@nixpkgs.nixlore.dev>
References: <508733@nixpkgs.nixlore.dev> <508733.rc3237359217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508733#discussion_r5098955380
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprcap/package.nix b/pkgs/by-name/hy/hyprcap/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    install -m755 hyprcap $out/bin/hyprcap
> +    wrapProgram $out/bin/hyprcap --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}

From a superficial check (sorry if it ends up being noise!), it would seem that you don't need `grim`, `hyprland`, `jq`, etc in the build PATH, so they are runtime dependencies and you can just `--prefix PATH : "${pkgs.lib.makeBinPath [ pkgs.grim pkgs.hyprland bla bla ]}`.

Regardless of whether you use `buildInputs`, you should consider what you put in the PATH with care: for example `pkgs.hyprland` will be whatever hyprland version is in nixpkgs, but the end user might be running a version from some other source (eg. from unstable or from some flake somewhere).

IDK anything about hyprland, so for all I know it might work fine if it's not the exact same version running the desktop, but, still, the end user will probably not want a whole new version of hyprland in their system (duplicating small utilities like `jq` is fine, of course).
