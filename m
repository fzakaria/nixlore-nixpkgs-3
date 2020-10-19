From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Mon, 19 Oct 2020 15:02:10 +0000
Message-ID: <85810.rc507825715@nixpkgs.nixlore.dev>
In-Reply-To: <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r507825715
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manticore/default.nix b/pkgs/development/python-modules/manticore/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    pyelftools
> +    unicorn
> +  ];
> +
> +  postPatch = ''
> +    # Python API is not used in the code, only z3 from PATH
> +    sed -ie s/z3-solver// setup.py
> +    '';

```suggestion
  postPatch = ''
    # Python API is not used in the code, only z3 from PATH
    sed -ie s/z3-solver// setup.py
  '';
```
Minor formatting. Could also move the comment outside of the string so it's not part of the derivation.
