From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurobi: init at 8.0.1
Date: Sun, 15 Jul 2018 06:41:31 +0000
Message-ID: <43543.rc202532928@nixpkgs.nixlore.dev>
In-Reply-To: <43543.rc202526989@nixpkgs.nixlore.dev>
References: <43543@nixpkgs.nixlore.dev> <43543.rc202526989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43543#discussion_r202532928
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gurobi/default.nix b/pkgs/applications/science/math/gurobi/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    url = "http://packages.gurobi.com/${versions.majorMinor version}/gurobi${version}_linux64.tar.gz";
> +    sha256 = "0y3lb0mngnyn7ql4s2n8qxnr1d2xcjdpdhpdjdxc4sc8f2w2ih18";
> +  };
> +
> +  sourceRoot = "gurobi${builtins.replaceStrings ["."] [""] version}/linux64";
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +  buildInputs = [ (python.withPackages (ps: [ ps.gurobipy ])) ];

Without `python.withPackages` the Gurobi interactive shell (which is a python script) is not able to find the `gurobipy` module.
