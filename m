From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.limnoria: Add optional dependencies and enable tests
Date: Tue, 15 Jun 2021 00:59:26 +0000
Message-ID: <84989.rc651372511@nixpkgs.nixlore.dev>
In-Reply-To: <84989.patch.4eb11fee51fd@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev> <84989.patch.4eb11fee51fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989#discussion_r651372511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
> @@ -17,16 +26,34 @@ buildPythonPackage rec {
>  
>    patchPhase = ''
>      sed -i 's/version=version/version="${version}"/' setup.py
> +
> +    # Unix's test suite assumes /bin/ls and /boot exists
> +    sed -i 's|/bin/ls|ls|' plugins/Unix/test.py
> +    sed -i 's|boot|bin|' plugins/Unix/test.py
>    '';

```suggestion
  postPhase = ''
    substituteInPlace setup.py \
      --replace "version=version" 'version="${version}"'

    substituteInPlace plugins/Unix/test.py \
      --replace "/bin/ls" "ls" \
      --replace "boot" "bin"
  '';
```
