From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Wed, 18 Dec 2019 01:44:41 +0000
Message-ID: <75827.rc359116408@nixpkgs.nixlore.dev>
In-Reply-To: <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev> <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#discussion_r359116408
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -165,38 +202,49 @@ in buildPythonPackage rec {
> [...]
> +    (concatStringsSep " " [
> +      "utils" # utils requires git, which is not allowed in the check phase
> +
> +      # "dataloader" # psutils correctly finds and triggers multiprocessing, but is too sandboxed to run -- resulting in numerous errors
> +      # ^^^^^^^^^^^^ NOTE: while test_dataloader does return errors, these are acceptable errors and do not interfere with the build
> +
> +      # tensorboard has acceptable failures for pytorch 1.3.x due to dependencies on tensorboard-plugins
> +      (with lib.versions; optionalString (major version == "1" && minor version == "3") "tensorboard")

```suggestion
      (with lib.versions; optionalString (majorMinor version == "1.3" ) "tensorboard")
```
