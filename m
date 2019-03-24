From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dnslib: init at 0.9.9
Date: Sun, 24 Mar 2019 14:32:27 +0000
Message-ID: <57101.rc268436510@nixpkgs.nixlore.dev>
In-Reply-To: <57101.patch.0e18f9487239@nixpkgs.nixlore.dev>
References: <57101@nixpkgs.nixlore.dev> <57101.patch.0e18f9487239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57101#discussion_r268436510
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnslib/default.nix b/pkgs/development/python-modules/dnslib/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "0.9.9";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0w8spp4fnw63xx9zj77zvgk1qabd97ifrj6gap2j36gydnarr42c";
> +  };
> +
> +  checkPhase = "VERSIONS=python ./run_tests.sh";

```suggestion
  checkPhase = "VERSIONS=${python.interpreter} ./run_tests.sh";
```
Because e.g. the PyPy executable isn't called python.
