From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pycuda: bump cudatoolkit dependency, fix boost, fix build
Date: Sun, 17 May 2020 20:22:05 +0000
Message-ID: <88031.rc426300939@nixpkgs.nixlore.dev>
In-Reply-To: <88031.rc426297980@nixpkgs.nixlore.dev>
References: <88031@nixpkgs.nixlore.dev> <88031.rc426297980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88031#discussion_r426300939
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycuda/default.nix b/pkgs/development/python-modules/pycuda/default.nix
> @@ -2,7 +2,6 @@
>  , fetchPypi
>  , fetchFromGitHub
>  , Mako
> -, boost

Right currently we're always calling 'boost_python-py3' instead of 'boost_python-py37', I'm trying to fix now but my nix is... passable

I tried doing
``` nix
 --boost-python-libname=boost_python${stdenv.lib.optionalString isPy3k 3${stdenv.lib.versions.minor python.version}}
```
But I'm guessing you can't nest like that?
