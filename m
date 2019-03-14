From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-tikz: init at 0.4.6
Date: Thu, 14 Mar 2019 14:55:10 +0000
Message-ID: <57583.rc265609846@nixpkgs.nixlore.dev>
In-Reply-To: <57583.rc265505026@nixpkgs.nixlore.dev>
References: <57583@nixpkgs.nixlore.dev> <57583.rc265505026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57583#discussion_r265609846
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-tikz/default.nix b/pkgs/development/python-modules/sphinxcontrib-tikz/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "0.4.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "4f362b11e3c2bd17d5f0f07fec03917c16fc5bbcda6fe31ee137c547ed6b03a3";
> +  };
> +
> +  propagatedBuildInputs = [ sphinx pdf2svg texLive ];

Both of these aren't Python packages and should hence not be propagated. Instead, their path should be patched into the source using `substituteAll`.
