From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Sat, 20 Jan 2018 14:06:18 +0000
Message-ID: <33673.rc162783465@nixpkgs.nixlore.dev>
In-Reply-To: <33673.patch.cec28b1b7b61@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev> <33673.patch.cec28b1b7b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#discussion_r162783465
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/jupyterKernels/default.nix b/pkgs/development/misc/jupyterKernels/default.nix
> @@ -0,0 +1,66 @@
> +{pkgs, python3, lib, kernelDefinitions ? null }:
> +

```
let
  defaultKernelDefinitions = {
    ...
  };
in {python3, lib, kernelDefinitions ? defaultKernelDefinitions }:
```
