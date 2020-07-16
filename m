From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.ovirt-engine-sdk: init at 4.3.3
Date: Thu, 16 Jul 2020 01:10:28 +0000
Message-ID: <73389.rc455451528@nixpkgs.nixlore.dev>
In-Reply-To: <73389.patch.6eb157a41b1a@nixpkgs.nixlore.dev>
References: <73389@nixpkgs.nixlore.dev> <73389.patch.6eb157a41b1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73389#discussion_r455451528
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -834,6 +834,10 @@ in {
>  
>    outcome = callPackage ../development/python-modules/outcome {};
>  
> +  ovirt-engine-sdk = callPackage ../development/python-modules/ovirt-engine-sdk {
> +    inherit (pkgs) libxml2Python;

this is probably not what we want, looks like libxml2Python is built with python2

```
  libxml2Python = let
    libxml2 = python2Packages.libxml2;
  in pkgs.buildEnv { # slightly hacky
    name = "libxml2+py-${res.libxml2.version}";
    paths = with libxml2; [ dev bin py ];
    inherit (libxml2) passthru;
    # the hook to find catalogs is hidden by buildEnv
    postBuild = ''
      mkdir "$out/nix-support"
      cp '${libxml2.dev}/nix-support/propagated-build-inputs' "$out/nix-support/"
    '';
  };
```
