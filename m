From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cirq: init at 0.6.1
Date: Thu, 30 Jan 2020 19:12:16 +0000
Message-ID: <78779.rc373140076@nixpkgs.nixlore.dev>
In-Reply-To: <78779.rc373093181@nixpkgs.nixlore.dev>
References: <78779@nixpkgs.nixlore.dev> <78779.rc373093181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78779#discussion_r373140076
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cirq/default.nix b/pkgs/development/python-modules/cirq/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    sortedcontainers
> +    sympy
> +    typing-extensions
> +  ];
> +
> +  doCheck = true;
> +  # pythonImportsCheck = [ "cirq" "cirq.Ciruit" ];  # cirq's importlib hook doesn't work here
> +  dontUseSetuptoolsCheck = true;

if ``dontUseSetuptoolsCheck`` isn't true, then ``setuptools test`` fails (i.e. ``setuptoolsCheckPhase``) b/c it can't find setup.py. ``pytestCheckHook`` will automatically run ``pytest``, so don't need ``setuptools test`` at all.
