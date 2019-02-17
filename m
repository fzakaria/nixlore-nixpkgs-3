From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opencascade-occt: init at 7.3.0p2
Date: Sun, 17 Feb 2019 20:06:35 +0000
Message-ID: <55561.rc257520710@nixpkgs.nixlore.dev>
In-Reply-To: <55561.patch.05bc231b3009@nixpkgs.nixlore.dev>
References: <55561@nixpkgs.nixlore.dev> <55561.patch.05bc231b3009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55561#discussion_r257520710
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencascade-occt/default.nix b/pkgs/development/libraries/opencascade-occt/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchurl {
> +    name = "occt-${commit}.tar.gz";
> +    url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=${commit};sf=tgz";
> +    sha256 = "0nc9k1nqpj0n99pr7qkva79irmqhh007dffwghiyzs031zhd7i6w";
> +  };
> +
> +  buildInputs = [ cmake tcl tk vtk mesa_glu libXext libXmu libXi doxygen ];

```suggestion
  nativeBuildInputs = [ cmake ];
  buildInputs = [ tcl tk vtk mesa_glu libXext libXmu libXi doxygen ];
```
cmake is usually only needed at compile time.
