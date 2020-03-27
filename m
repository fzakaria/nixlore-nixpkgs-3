From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qiskit-ignis: init at 0.2.0
Date: Fri, 27 Mar 2020 21:06:27 +0000
Message-ID: <83306.rc399537871@nixpkgs.nixlore.dev>
In-Reply-To: <83306.patch.1f18c5a79b3d@nixpkgs.nixlore.dev>
References: <83306@nixpkgs.nixlore.dev> <83306.patch.1f18c5a79b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83306#discussion_r399537871
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-ignis/default.nix b/pkgs/development/python-modules/qiskit-ignis/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    numpy
> +    qiskit-terra
> +    scipy
> +  ];
> +
> +  # Tests
> +  pythonImportsCheck = [ "qiskit.ignis" ];
> +  dontUseSetuptoolsCheck = true;

```suggestion
  dontUseSetuptoolsCheck = true;
  preCheck = ''export HOME=$TMPDIR'';
```
```
>           mkdir(name, mode)
E           PermissionError: [Errno 13] Permission denied: '/homeless-shelter'

/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/os.py:221: PermissionError
```
