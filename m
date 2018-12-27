From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sip: do not build tools for non-default sip module
Date: Thu, 27 Dec 2018 17:20:33 +0000
Message-ID: <52968.rc244193324@nixpkgs.nixlore.dev>
In-Reply-To: <52968.patch.943343650653@nixpkgs.nixlore.dev>
References: <52968@nixpkgs.nixlore.dev> <52968.patch.943343650653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52968#discussion_r244193324
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
> @@ -12,12 +16,23 @@ buildPythonPackage rec {
> [...]
> +  nativeBuildInputs = [ python ];
> +
> +  configureScript = "python configure.py";
> +
> +  configureFlags = (
> +    if (!withModule) then [ "--no-module" ] else [
> +      "--sip-module" sipModule
> +      "-d" "${placeholder "out"}/lib/${python.libPrefix}/site-packages"

python.sitePackages
