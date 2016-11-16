From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fetchpypi: fetch tarballs from pypi
Date: Wed, 16 Nov 2016 22:29:00 +0000
Message-ID: <20481.rc88346555@nixpkgs.nixlore.dev>
In-Reply-To: <20481.patch.70b41ef707c8@nixpkgs.nixlore.dev>
References: <20481@nixpkgs.nixlore.dev> <20481.patch.70b41ef707c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20481#discussion_r88346555
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2456,13 +2458,10 @@ in {
>    };
>  
>    cycler = buildPythonPackage rec {

I found `buildPyPIPackage` cool, because it can set `meta`, `name` and `version` attributes on its own.
Is there a reason for not using this approach?
