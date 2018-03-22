From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: include numpy in python environment
Date: Thu, 22 Mar 2018 06:29:01 +0000
Message-ID: <37595.rc176318589@nixpkgs.nixlore.dev>
In-Reply-To: <37595.patch.dff672ec7c30@nixpkgs.nixlore.dev>
References: <37595@nixpkgs.nixlore.dev> <37595.patch.dff672ec7c30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37595#discussion_r176318589
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/paraview/default.nix b/pkgs/applications/graphics/paraview/default.nix
> @@ -47,6 +52,16 @@ stdenv.mkDerivation rec {
>      qtxmlpatterns
>    ];
>  
> +  # Paraview links into the Python library, resolving symbolic links on the way,
> +  # so we need to put the correct sitePackages (with numpy) back on the path
> +  postInstall = ''
> +    wrapProgram $out/bin/paraview \
> +      --prefix PYTHONPATH ":" "${pythonWithNumpy}/${pythonWithNumpy.sitePackages}"

We prefer to use `--set` instead so that one cannot break the wrapper.
