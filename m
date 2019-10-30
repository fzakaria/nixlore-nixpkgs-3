From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdime: init at 1.0.6
Date: Wed, 30 Oct 2019 15:26:14 +0000
Message-ID: <61606.rc340686372@nixpkgs.nixlore.dev>
In-Reply-To: <61606.patch.1b28f782732e@nixpkgs.nixlore.dev>
References: <61606@nixpkgs.nixlore.dev> <61606.patch.1b28f782732e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61606#discussion_r340686372
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, jinja2
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "nbdime";
> +  version = "1.0.6";
> +  disabled = !isPy3k;
> +  jsonschema = callPackage ../poetry/jsonschema.nix;

```suggestion
```
not okay, python packages in nix work by constructing a PYTHONPATH in an environment, if you add a different version of a dependency, then it's not deterministic which will be loaded first. So this will work if you load ONLY this package; but if a dependency of this package, or an environment with other packages, also use jsonschema: this will cause conflicts as to which package to use.

poetry gets away with this, because it's largely only used to build a package, but doesn't propagate it's dependencies to runtime.
