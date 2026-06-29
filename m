From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyoxigraph: merge definitions with oxigraph package
Date: Mon, 29 Jun 2026 22:36:16 +0000
Message-ID: <529198.rc3495084945@nixpkgs.nixlore.dev>
In-Reply-To: <529198.patch.f9c508e1bfc9@nixpkgs.nixlore.dev>
References: <529198@nixpkgs.nixlore.dev> <529198.patch.f9c508e1bfc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529198#discussion_r3495084945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260629223616.8Vne1-Q26VAj679CjqE9GmEThbunbXyROePWwQLyTLE@z>

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14817,7 +14817,13 @@ self: super: with self; {
> [...]
>    pyowm = callPackage ../development/python-modules/pyowm { };
>  
> -  pyoxigraph = callPackage ../development/python-modules/pyoxigraph { };
> +  pyoxigraph = toPythonModule (
> +    pkgs.oxigraph.override {
> +      inherit buildPythonPackage;
> +      enablePython = true;
> +      pythonPackages = self;

```suggestion
      python3Packages = self;
```
