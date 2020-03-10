From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-fulltoc: init at 1.2.0
Date: Tue, 10 Mar 2020 16:56:43 +0000
Message-ID: <74346.rc390465129@nixpkgs.nixlore.dev>
In-Reply-To: <74346.patch.3beba4b981d4@nixpkgs.nixlore.dev>
References: <74346@nixpkgs.nixlore.dev> <74346.patch.3beba4b981d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74346#discussion_r390465129
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix b/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildPythonPackage, fetchPypi, sphinx, pbr }:
> +
> +buildPythonPackage rec {
> +  pname = "sphinxcontrib-fulltoc";
> +  version = "1.2.0";

```suggestion
  version = "1.2.0";
  disabled = isPy27;
```
not sure about this one, pkgutil namespaces are broken in nixpkgs (because they can't scan multiple directories).

But python2 is EOL, so I think adding new packages which don't support it, is okay.
