From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.caiman: init at 1.6.4
Date: Wed, 11 Dec 2019 08:18:09 +0000
Message-ID: <75482.rc356452820@nixpkgs.nixlore.dev>
In-Reply-To: <75482.patch.d0b30db4252b@nixpkgs.nixlore.dev>
References: <75482@nixpkgs.nixlore.dev> <75482.patch.d0b30db4252b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75482#discussion_r356452820
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/caiman/default.nix b/pkgs/development/python-modules/caiman/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +qt5.mkDerivationWith buildPythonPackage rec {
> +  pname = "caiman";
> +  version = "1.6.4";
> +
> +  src = fetchFromGitHub {
> +      owner = "flatironinstitute";
> +      repo = pname;
> +      rev = "v"+version;

```suggestion
      rev = "v${version}";
```
