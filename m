From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manylinux packages for Python
Date: Thu, 21 Nov 2019 17:48:26 +0000
Message-ID: <73866.rc349230115@nixpkgs.nixlore.dev>
In-Reply-To: <73866.rc349223110@nixpkgs.nixlore.dev>
References: <73866@nixpkgs.nixlore.dev> <73866.rc349223110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73866#discussion_r349230115
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9181,6 +9181,8 @@ in
>    pypy27Packages = pypy27.pkgs;
>    pypy3Packages = pypy3.pkgs;
>  
> +  manylinuxPackages = callPackage ./../development/interpreters/python/manylinux { };

> This is kind of confusing as a top-level attribute (as it's python specific, but seems like it could be something broader)

These are not Python libraries, but just lists of derivations. They are used with Python packages but are not Python-version specific. Having some kind of indicator that they are related to Python is not be a bad idea.

> I'm also in favor of them being renamed from manylinuxXXXXPackage to buildManylinuxXXXXPackage

They are not build functions either. The lists are just that, lists, and the other ones are derivations but are not meant to be used; you do not want to patchelf libs via the symlink tree because you would retain too many dependencies that way.

Ideally every package set contains only derivations, not functions or anything else. We're far from there but its important to consider.
