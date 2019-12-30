From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] sourcehut/update-4
Date: Mon, 30 Dec 2019 02:20:30 +0000
Message-ID: <76677.rc361887071@nixpkgs.nixlore.dev>
In-Reply-To: <76677.patch.5ff450e83f68@nixpkgs.nixlore.dev>
References: <76677@nixpkgs.nixlore.dev> <76677.patch.5ff450e83f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76677#discussion_r361887071
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/todo.nix b/pkgs/applications/version-management/sourcehut/todo.nix
> @@ -31,33 +31,13 @@ buildPythonPackage rec {
> [...]
> -    '';
> -  in ''
> -    cp -f ${config} config.ini
> -
> -    # pytest tests fail
> -    # pytest tests/
> -  '';
> +  dontUseSetuptoolsCheck = true;

```suggestion
  doCheck = false;
```
