From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.limnoria: Add optional dependencies and enable tests
Date: Thu, 17 Jun 2021 01:09:49 +0000
Message-ID: <84989.rc653154581@nixpkgs.nixlore.dev>
In-Reply-To: <84989.rc652280638@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev> <84989.rc652280638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989#discussion_r653154581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
> @@ -15,18 +25,37 @@ buildPythonPackage rec {
> [...]
> -  patchPhase = ''
> -    sed -i 's/version=version/version="${version}"/' setup.py
> +  postPhase = ''
> +    substituteInPlace setup.py \
> +      --replace "version=version" 'version="${version}"'
> +
> +    substituteInPlace plugins/Unix/test.py \
> +      --replace "/bin/ls" "ls" \

The tests still error.
