From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Fri, 24 Apr 2020 18:35:00 +0000
Message-ID: <85810.rc414782402@nixpkgs.nixlore.dev>
In-Reply-To: <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r414782402
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manticore/default.nix b/pkgs/development/python-modules/manticore/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    capstone
> +    pyelftools
> +    unicorn
> +  ];
> +
> +  patchPhase = ''sed -ie s/pyevmasm==0.2.0/pyevmasm/ setup.py'';
> +
> +  preCheck = ''export PATH=${z3-solver}/bin:$PATH'';

Does it always need z3solver/bin on path? during normal execution? Is this still necessary if you use the built-in ``pythonPackages.z3`` as recommended elsewhere?
