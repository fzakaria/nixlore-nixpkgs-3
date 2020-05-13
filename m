From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horizon-eda: init at 1.1.1
Date: Wed, 13 May 2020 18:34:34 +0000
Message-ID: <86694.rc424649165@nixpkgs.nixlore.dev>
In-Reply-To: <86694.patch.50c7b7703530@nixpkgs.nixlore.dev>
References: <86694@nixpkgs.nixlore.dev> <86694.patch.50c7b7703530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86694#discussion_r424649165
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig wrapGAppsHook ];
> +
> +  NIX_CFLAGS_COMPILE = "-I${opencascade}/include/oce";
> +
> +  installPhase = ''
> +                make install INSTALL=${coreutils}/bin/install DESTDIR=$out PREFIX=
> +  '';

Incorrect indentation:

```diff
   installPhase = ''
-                make install INSTALL=${coreutils}/bin/install DESTDIR=$out PREFIX=
+    make install INSTALL=${coreutils}/bin/install DESTDIR=$out PREFIX=
   '';
```
