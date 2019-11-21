From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manylinux packages for Python
Date: Thu, 21 Nov 2019 17:33:04 +0000
Message-ID: <73866.rc349223110@nixpkgs.nixlore.dev>
In-Reply-To: <73866.patch.6530535b2040@nixpkgs.nixlore.dev>
References: <73866@nixpkgs.nixlore.dev> <73866.patch.6530535b2040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73866#discussion_r349223110
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9181,6 +9181,8 @@ in
>    pypy27Packages = pypy27.pkgs;
>    pypy3Packages = pypy3.pkgs;
>  
> +  manylinuxPackages = callPackage ./../development/interpreters/python/manylinux { };

This is kind of confusing as a top-level attribute (as it's python specific, but seems like it could be something broader), I think the `manylinux*` builders should live alongside buildPythonPackages under pythonX.pkgs

I'm also in favor of them being renamed from `manylinuxXXXXPackage` to `buildManylinuxXXXXPackage`
