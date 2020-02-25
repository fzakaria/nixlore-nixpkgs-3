From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] breezy: init at 3.0.2
Date: Tue, 25 Feb 2020 02:24:48 +0000
Message-ID: <80808.rc383625389@nixpkgs.nixlore.dev>
In-Reply-To: <80808.patch.0535bae51d81@nixpkgs.nixlore.dev>
References: <80808@nixpkgs.nixlore.dev> <80808.patch.0535bae51d81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80808#discussion_r383625389
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -502,6 +502,8 @@ in {
>  
>    braintree = callPackage ../development/python-modules/braintree { };
>  
> +  breezy = callPackage ../development/python-modules/breezy { };

We need to add a symlink to make it compatible with bazaar:
```suggestion
  breezy = with python3Packages; (toPythonApplication breezy).overrideAttrs (self:
    { # symlink for bazaar compatibility
      postInstall = ''ln -s "$out/bin/brz" "$out/bin/bzr"'';
    });
```
