From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove unnecessary `sentry-sdk` dependencies causing problems in python27 builds
Date: Sun, 27 Oct 2019 21:24:22 +0000
Message-ID: <72099.rc339364715@nixpkgs.nixlore.dev>
In-Reply-To: <72099.patch.2ffa30a66244@nixpkgs.nixlore.dev>
References: <72099@nixpkgs.nixlore.dev> <72099.patch.2ffa30a66244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72099#discussion_r339364715
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, buildPythonPackage, fetchPypi, urllib3, certifi, django, flask, tornado, sanic, aiohttp, bottle, rq, falcon, pyramid, celery }:
> +{ stdenv, buildPythonPackage, fetchPypi, urllib3, certifi, django, flask, tornado, bottle, rq, falcon }:

to fix your evaluation
```suggestion
{ stdenv, buildPythonPackage, fetchPypi, isPy3k, urllib3, certifi, django, flask, tornado, bottle, rq, falcon }:
```
