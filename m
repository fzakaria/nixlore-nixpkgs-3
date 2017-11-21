From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Jupyterhub
Date: Tue, 21 Nov 2017 03:23:35 +0000
Message-ID: <31871.rc152171156@nixpkgs.nixlore.dev>
In-Reply-To: <31871.patch.e8ff1e079f3a@nixpkgs.nixlore.dev>
References: <31871@nixpkgs.nixlore.dev> <31871.patch.e8ff1e079f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31871#discussion_r152171156
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, requests
> +, nodejs-8_x
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "jupyterhub";
> +  version = "0.8.1";
> +  name = "${pname}-${version}";

Since https://github.com/NixOS/nixpkgs/commit/78ed9da5e4d9c4cd3451d10195f816eb0c0983d8 name defaults to pname + version so this is not required anymore.
