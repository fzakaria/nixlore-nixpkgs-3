From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: buildPyPIPackage and generated data
Date: Thu, 27 Oct 2016 10:12:53 +0000
Message-ID: <16005.rc85306777@nixpkgs.nixlore.dev>
In-Reply-To: <16005.patch.a45685ee60fa@nixpkgs.nixlore.dev>
References: <16005@nixpkgs.nixlore.dev> <16005.patch.a45685ee60fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16005#discussion_r85306777
X-GitHub-Login: Mic92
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

Is fetchgit required here?
The good thing about your github structure is, that it is pretty readable. 
We could generate a compressed version of your directory structure for downloading automatically via travis-ci.
Maybe putting all packages with the same prefix into the same file and compress the whole thing with `xz` to reduce the overall size.
