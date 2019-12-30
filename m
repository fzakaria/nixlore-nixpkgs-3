From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] sourcehut/update-4
Date: Mon, 30 Dec 2019 02:21:02 +0000
Message-ID: <76677.rc361887104@nixpkgs.nixlore.dev>
In-Reply-To: <76677.patch.90cc8993aaf7@nixpkgs.nixlore.dev>
References: <76677@nixpkgs.nixlore.dev> <76677.patch.90cc8993aaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76677#discussion_r361887104
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/core.nix b/pkgs/applications/version-management/sourcehut/core.nix
> @@ -57,17 +57,7 @@ buildPythonPackage rec {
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
