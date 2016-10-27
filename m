From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: buildPyPIPackage and generated data
Date: Thu, 27 Oct 2016 10:35:45 +0000
Message-ID: <16005.rc85310182@nixpkgs.nixlore.dev>
In-Reply-To: <16005.rc85306777@nixpkgs.nixlore.dev>
References: <16005@nixpkgs.nixlore.dev> <16005.rc85306777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16005#discussion_r85310182
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/buildpypi.nix b/pkgs/development/interpreters/python/buildpypi.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +
> +{ name
> +, version ? ""
> +, ... } @ attrs:
> +
> +let
> +  pypi-src = fetchgit {

> Is fetchgit required here?

Since GitHub can produce archives for a specific revision we could use `fetchurl`. But, where we really want to go to is fetchTarbal` along with a sha256. That way, Hydra can evaluate it. Without fetchTarball + sha256 Hydra cannot evaluate it. That's the reason why this is on hold. See also [my latest mail](https://mail-archive.com/nix-dev@lists.science.uu.nl/msg27110.html).

Another option to reduce the size is to work with two repositories, one that has a JSON for each package, and another one that has package names along with hashes of the JSON files. This repo we would then refer to from Nixpkgs. It would replace downloading a big file with (possibly many) tiny ones.
