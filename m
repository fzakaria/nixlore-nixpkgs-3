From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homely: init at 0.15.3
Date: Wed, 25 Nov 2020 15:21:05 +0000
Message-ID: <49054.rc530452513@nixpkgs.nixlore.dev>
In-Reply-To: <49054.rc433826543@nixpkgs.nixlore.dev>
References: <49054@nixpkgs.nixlore.dev> <49054.rc433826543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49054#discussion_r530452513
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/homely/default.nix b/pkgs/applications/misc/homely/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, pythonPackages }:

As a concrete GitHub suggestion, 

```suggestion
{ stdenv
, buildPythonApplication
, fetchPypi
, attrs
, setuptools_scm
, requests
, simplejson
, click
, pythondaemon
}:

buildPythonApplication rec {
  version = "0.15.3";
  pname = "homely";

  src = fetchPypi {
    inherit pname version;
    sha256 = "2aa7461b583660bf8d9ad776c184fa7a1272141a5c0faaf78a76bc3e8c39db6d";
  };

  buildInputs = [ attrs setuptools_scm ];
  propagatedBuildInputs = [
    requests
    simplejson
    click
    pythondaemon
  ];
```
