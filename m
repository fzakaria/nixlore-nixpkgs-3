From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH and NIX_PYTHON_SCRIPT_NAME
Date: Sun, 28 May 2017 17:30:17 +0000
Message-ID: <25985.rc118845680@nixpkgs.nixlore.dev>
In-Reply-To: <25985.patch.aa11a042ed96@nixpkgs.nixlore.dev>
References: <25985@nixpkgs.nixlore.dev> <25985.patch.aa11a042ed96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25985#discussion_r118845680
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -184,6 +184,9 @@ in stdenv.mkDerivation {
>          # We're also not interested in building Windows installers.
>          find "$out" -name 'wininst*.exe' | xargs -r rm -f
>  
> +        # Include a sitecustomize.py file
> +        cp ${../../sitecustomize.py} $out/${sitePackages}/sitecustomize.py
> +

Somehow Python 2.7 does not like this :confused:
