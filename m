From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] Vdirsyncer update
Date: Mon, 23 Apr 2018 07:18:42 +0000
Message-ID: <39195.rc183295349@nixpkgs.nixlore.dev>
In-Reply-To: <39195.patch.49f55fa33759@nixpkgs.nixlore.dev>
References: <39195@nixpkgs.nixlore.dev> <39195.patch.49f55fa33759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39195#discussion_r183295349
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vdirsyncer/default.nix b/pkgs/tools/misc/vdirsyncer/default.nix
> @@ -1,33 +1,61 @@
> [...]
> +      mkdir $out/include $out/lib
> +      cp $out/bin/libvdirsyncer_rustext* $out/lib
> +      rm -r $out/bin
> +      cp target/vdirsyncer_rustext.h $out/include
> +    '';
>    };
> +in pythonPackages.buildPythonApplication rec {
> +  inherit version name src;

Please specify `pname` instead of `name`.
