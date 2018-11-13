From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.arelle: 2017-08-24 -> 18.3
Date: Tue, 13 Nov 2018 13:23:00 +0000
Message-ID: <50308.rc233034333@nixpkgs.nixlore.dev>
In-Reply-To: <50308.patch.eaef9bc7d6f3@nixpkgs.nixlore.dev>
References: <50308@nixpkgs.nixlore.dev> <50308.patch.eaef9bc7d6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50308#discussion_r233034333
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
> @@ -16,30 +16,34 @@ buildPythonPackage rec {
> [...]
>    ];
>  
>    # arelle-gui is useless without gui dependencies, so delete it when !gui.
>    postInstall = lib.optionalString (!gui) ''
>      find $out/bin -name "*arelle-gui*" -delete
> +  '' + lib.optionalString (gui) ''
> +    targetDir=$out/${python.sitePackages}
> +    cp -vr $src/arelle $targetDir

Can you add a comment why these two lines are necessary?
