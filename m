From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Fri, 24 Apr 2020 18:26:45 +0000
Message-ID: <85810.rc414777624@nixpkgs.nixlore.dev>
In-Reply-To: <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r414777624
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manticore/default.nix b/pkgs/development/python-modules/manticore/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    z3-solver
> +    setuptools
> +    capstone
> +    pyelftools
> +    unicorn
> +  ];
> +
> +  patchPhase = ''sed -ie s/pyevmasm==0.2.0/pyevmasm/ setup.py'';

```suggestion
  postPatch = ''sed -ie s/pyevmasm==0.2.0/pyevmasm/ setup.py'';
```
For compatibility with (possible) future patches
