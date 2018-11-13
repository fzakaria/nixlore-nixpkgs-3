From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.arelle: 2017-08-24 -> 18.3
Date: Tue, 13 Nov 2018 13:30:24 +0000
Message-ID: <50308.rc233036815@nixpkgs.nixlore.dev>
In-Reply-To: <50308.rc233036601@nixpkgs.nixlore.dev>
References: <50308@nixpkgs.nixlore.dev> <50308.rc233036601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50308#discussion_r233036815
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
> @@ -16,30 +15,37 @@ buildPythonPackage rec {
> [...]
>    postInstall = lib.optionalString (!gui) ''
>      find $out/bin -name "*arelle-gui*" -delete
> +  '' +
> +  # By default, not the entirety of the src dir is copied. This means we don't
> +  # copy the `images` dir, which is needed for the gui version.
> +  lib.optionalString (gui) ''
> +    targetDir=$out/${python.sitePackages}
> +    cp -vr $src/arelle $targetDir

No, but it does give extra debug output, which might be useful
