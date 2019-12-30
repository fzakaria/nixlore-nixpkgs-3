From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] sourcehut/update-4
Date: Mon, 30 Dec 2019 02:20:23 +0000
Message-ID: <76677.rc361887064@nixpkgs.nixlore.dev>
In-Reply-To: <76677.patch.d0c08d8d9b54@nixpkgs.nixlore.dev>
References: <76677@nixpkgs.nixlore.dev> <76677.patch.d0c08d8d9b54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76677#discussion_r361887064
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/scm.nix b/pkgs/applications/version-management/sourcehut/scm.nix
> @@ -25,22 +25,7 @@ buildPythonPackage rec {
> [...]
> -
> -      [meta.sr.ht]
> -      origin=http://meta.sr.ht.local
> -    '';
> -  in ''
> -    cp -f ${config} config.ini
> -  '';
> +  dontUseSetuptoolsCheck = true;

```suggestion
  doCheck = false;
```
