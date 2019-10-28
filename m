From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove unnecessary `sentry-sdk` dependencies causing problems in python27 builds
Date: Mon, 28 Oct 2019 06:00:27 +0000
Message-ID: <72099.rc339410697@nixpkgs.nixlore.dev>
In-Reply-To: <72099.patch.2ffa30a66244@nixpkgs.nixlore.dev>
References: <72099@nixpkgs.nixlore.dev> <72099.patch.2ffa30a66244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72099#discussion_r339410697
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, buildPythonPackage, fetchPypi, urllib3, certifi, django, flask, tornado, sanic, aiohttp, bottle, rq, falcon, pyramid, celery }:
> +{ stdenv, buildPythonPackage, fetchPypi, isPy3k, urllib3, certifi, django, flask, tornado, bottle, rq, falcon }:

need to add the other packages back, even if they aren't being used in py2 evaluation
```suggestion
{ stdenv, buildPythonPackage, fetchPypi, isPy3k, urllib3, certifi, django, flask, tornado, bottle, rq, falcon, celery pyramid, sanic, aiohttp }:
```
