From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Fri, 27 Nov 2020 23:04:23 +0000
Message-ID: <85810.rc531803921@nixpkgs.nixlore.dev>
In-Reply-To: <85810.rc529571479@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.rc529571479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r531803921
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manticore/default.nix b/pkgs/development/python-modules/manticore/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    wasm
> +  ] ++ lib.optionals (stdenv.isLinux) [
> +    capstone
> +    pyelftools
> +    unicorn
> +  ];
> +
> +  # Python API is not used in the code, only z3 from PATH

Not sure if I understand. The program is constructed in a way that it looks for z3 on PATH (or other solver, there is support for multiple) so if you want to use manticore with z3 you would do `nix-shell -p python3Packages.manticore z3`. The `z3-solver` dependency is not referenced anywhere in the code, it just uses the fact the `z3-solver` will place `z3` on PATH.
