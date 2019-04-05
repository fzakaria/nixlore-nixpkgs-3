From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime-merge: init at 1107
Date: Fri, 05 Apr 2019 04:54:35 +0000
Message-ID: <58994.rc272444216@nixpkgs.nixlore.dev>
In-Reply-To: <58994.patch.148119b9a663@nixpkgs.nixlore.dev>
References: <58994@nixpkgs.nixlore.dev> <58994.patch.148119b9a663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58994#discussion_r272444216
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
> @@ -0,0 +1,107 @@
> [...]
> +, pkexecPath ? "/run/wrappers/bin/pkexec", gksuSupport ? false, gksu
> +, writeScript, common-updater-scripts, curl, gnugrep
> +}:
> +
> +assert gksuSupport -> gksu != null;
> +
> +let
> +  libPath = stdenv.lib.makeLibraryPath [xorg.libX11 glib gtk3 cairo pango];

```suggestion
  libPath = stdenv.lib.makeLibraryPath [ xorg.libX11 glib gtk3 cairo pango ];
```
