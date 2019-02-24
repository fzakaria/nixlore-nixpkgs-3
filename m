From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Initialize python pyviz stack and intake
Date: Sun, 24 Feb 2019 22:24:24 +0000
Message-ID: <56303.rc259644207@nixpkgs.nixlore.dev>
In-Reply-To: <56303.patch.751fdd8ae607@nixpkgs.nixlore.dev>
References: <56303@nixpkgs.nixlore.dev> <56303.patch.751fdd8ae607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56303#discussion_r259644207
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intake/default.nix b/pkgs/development/python-modules/intake/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    # single test assumes python for executable name
> +    PATH=$out/bin:$PATH HOME=$(mktemp -d) pytest --ignore=intake/catalog/tests/test_default.py
> +  '';
> +
> +  meta = with lib; {
> +    description = "Data load and catalog system";
> +    homepage = https://github.com/ContinuumIO/intake;
> +    license = licenses.bsdOriginal;

```suggestion
    license = licenses.bsd2;
```
