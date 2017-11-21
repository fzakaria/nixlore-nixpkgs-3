From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Jupyterhub
Date: Tue, 21 Nov 2017 03:26:16 +0000
Message-ID: <31871.rc152171427@nixpkgs.nixlore.dev>
In-Reply-To: <31871.patch.e8ff1e079f3a@nixpkgs.nixlore.dev>
References: <31871@nixpkgs.nixlore.dev> <31871.patch.e8ff1e079f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31871#discussion_r152171427
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    sha256 = "100cf18d539802807a45450d38fefbb376cf1c810f3b1b31be31638829a5c69c";
> +  };
> +
> +  preBuild = "mkdir .home; HOME=$PWD/.home";
> +  
> +  buildInputs =
> +    [
> +      requests

`requests` should probably also be in `propagatedBuildInputs`.
