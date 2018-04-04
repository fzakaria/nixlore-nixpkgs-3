From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hdbscan: init at 0.8.12
Date: Wed, 04 Apr 2018 19:40:06 +0000
Message-ID: <37762.rc179259651@nixpkgs.nixlore.dev>
In-Reply-To: <37762.patch.f716e4a7d032@nixpkgs.nixlore.dev>
References: <37762@nixpkgs.nixlore.dev> <37762.patch.f716e4a7d032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37762#discussion_r179259651
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdbscan/default.nix b/pkgs/development/python-modules/hdbscan/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "hdbscan";
> +  version = "0.8.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "scikit-learn-contrib";
> +    repo = "hdbscan";
> +    rev = "12c301b03ca82f66e09a1e7ef9a8b6dd9265b1ce";

You should use `rev = version;`.
