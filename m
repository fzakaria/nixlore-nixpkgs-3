From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.voltron: init at 0.1.7
Date: Thu, 29 Dec 2016 08:35:27 +0000
Message-ID: <21398.rc94111961@nixpkgs.nixlore.dev>
In-Reply-To: <21398.patch.8269f59069a8@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev> <21398.patch.8269f59069a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398#discussion_r94111961
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Flask-RESTful/default.nix b/pkgs/development/python-modules/Flask-RESTful/default.nix
> @@ -0,0 +1,23 @@
> +{
> +stdenv, pkgs, python, wrapPython, buildPythonPackage,

just pass `lib` instead of `stdenv`. Furthermore, never pass the whole package set `pkgs`, instead pass individual applications/libraries, like in this case `fetchurl`. `wrapPython` is not used so you don't need to pass it, and neither should you pass `python`.
