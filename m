From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurobi: init at 8.0.1
Date: Sat, 14 Jul 2018 22:44:36 +0000
Message-ID: <43543.rc202526989@nixpkgs.nixlore.dev>
In-Reply-To: <43543.patch.d6874a7e1edf@nixpkgs.nixlore.dev>
References: <43543@nixpkgs.nixlore.dev> <43543.patch.d6874a7e1edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43543#discussion_r202526989
X-GitHub-Login: shlevy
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

This should work by just having `python` and `pythonPackages.gurobipy` here
