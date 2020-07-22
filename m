From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plexamp: init
Date: Wed, 22 Jul 2020 16:00:07 +0000
Message-ID: <85408.rc458902728@nixpkgs.nixlore.dev>
In-Reply-To: <85408.patch.f80df2f157e0@nixpkgs.nixlore.dev>
References: <85408@nixpkgs.nixlore.dev> <85408.patch.f80df2f157e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85408#discussion_r458902728
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  multiPkgs = null; # no 32bit needed
> +  extraPkgs = pkgs: appimageTools.defaultFhsEnvArgs.multiPkgs pkgs ++ [ pkgs.bash ];
> +
> +  extraInstallCommands = ''
> +    ln -s $out/bin/${name} $out/bin/${pname}
> +    install -m 444 -D ${appimageContents}/plexamp.desktop $out/share/applications/plexamp.desktop
> +    install -m 444 -D ${appimageContents}/plexamp.png \
> +      $out/plexamp.png

```suggestion
      $out/share/icons/hicolor/512x512/apps/plexamp.png
```
