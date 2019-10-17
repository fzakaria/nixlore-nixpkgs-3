From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.confuse: init at 1.0.0
Date: Thu, 17 Oct 2019 00:08:24 +0000
Message-ID: <71263.rc335761837@nixpkgs.nixlore.dev>
In-Reply-To: <71263.patch.53ebe031dcf2@nixpkgs.nixlore.dev>
References: <71263@nixpkgs.nixlore.dev> <71263.patch.53ebe031dcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71263#discussion_r335761837
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confuse/default.nix b/pkgs/development/python-modules/confuse/default.nix
> @@ -0,0 +1,27 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  isPy3k,
> +  pyyaml
> +}:

although kind of weird, generally the style is like:
```
{ lib
, buildPythonPackage
, fetchPypi
....
```
helps to save on diff noise, as it's now 1 line = 1 change
