From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: merge expressions of interpreters
Date: Mon, 31 Dec 2018 13:29:20 +0000
Message-ID: <53123.rc244584821@nixpkgs.nixlore.dev>
In-Reply-To: <53123.patch.f665828fa374@nixpkgs.nixlore.dev>
References: <53123@nixpkgs.nixlore.dev> <53123.patch.f665828fa374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53123#discussion_r244584821
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7951,22 +7951,13 @@ in
>    python2Packages = python2.pkgs;
>    python3Packages = python3.pkgs;
>  
> +  pythonInterpreters = callPackage ./../development/interpreters/python {};
> +  inherit (pythonInterpreters) python35 python36 python37;
> +
>    python27 = callPackage ../development/interpreters/python/cpython/2.7 {

Not sure yet whether also to merge 2.7 because that one has quite a bit more differences.
