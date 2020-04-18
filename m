From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beluga: 20180403 -> unstable-2020-03-11
Date: Sat, 18 Apr 2020 18:33:56 +0000
Message-ID: <84535.rc410733785@nixpkgs.nixlore.dev>
In-Reply-To: <84535.patch.ad7b7367b619@nixpkgs.nixlore.dev>
References: <84535@nixpkgs.nixlore.dev> <84535.patch.ad7b7367b619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84535#discussion_r410733785
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/beluga/default.nix b/pkgs/applications/science/logic/beluga/default.nix
> @@ -1,32 +1,38 @@
> -{ stdenv, fetchFromGitHub, ocamlPackages, omake }:
> +{ stdenv, fetchFromGitHub, ocamlPackages, rsync }:
>  
> -stdenv.mkDerivation {
> -  name = "beluga-20180403";
> +ocamlPackages.buildDunePackage {
> +  pname = "beluga";
> +  version = "unstable-20200311";

```suggestion
  version = "unstable-2020-03-11";
```
Generally we put dashes to make this readable.
