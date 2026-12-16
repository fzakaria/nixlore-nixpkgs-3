From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zasper: init at 2.3.1
Date: Wed, 16 Dec 2026 15:09:31 +0000
Message-ID: <598685.rc4948115637@nixpkgs.nixlore.dev>
In-Reply-To: <598685.patch.89f666a0c3d9@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev> <598685.patch.89f666a0c3d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#discussion_r4948115637
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216150931.SL6igAxHqjknA3XrlGLpl7_iWrqJVojMb2uYI-u3OZE@z>

> diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  preBuild = ''
> +    cp -r ${finalAttrs.ui} ui/build
> +    chmod -R u+w ui/build
> +  '';
> +
> +  # The desktop (Wails) build is macOS-only; the default build is the web app.
> +  subPackages = [ "." ];

According to the docs, that's the module default.
https://github.com/NixOS/nixpkgs/blob/26b2f60646e85c8e55824018e9b14b9b94c1d18b/pkgs/top-level/all-packages.nix#L6211:C3
