From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uberwriter: init at 2019-11-29 (and update dependency pypandoc to unstable)
Date: Tue, 17 Dec 2019 22:43:18 +0000
Message-ID: <75840.rc359068506@nixpkgs.nixlore.dev>
In-Reply-To: <75840.patch.4988f6246fe0@nixpkgs.nixlore.dev>
References: <75840@nixpkgs.nixlore.dev> <75840.patch.4988f6246fe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75840#discussion_r359068506
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/uberwriter/default.nix b/pkgs/applications/editors/uberwriter/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pythonEnv = pythonPackages.python.withPackages(p: with p;
> +    [ regex setuptools python-Levenshtein pyenchant pygobject3 pycairo pypandoc ]);
> +  texliveDist = texlive.combined.scheme-medium;
> +
> +in stdenv.mkDerivation rec {
> +  name = "${pname}-unstable-${version}";
> +  pname = "uberwriter";
> +  version = "2019-11-29";

```suggestion
  version = "unstable-2019-11-29";
```
