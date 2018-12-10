From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] caffe2: Use python36Packages explicitly.
Date: Mon, 10 Dec 2018 07:05:27 +0000
Message-ID: <51809.rc240100177@nixpkgs.nixlore.dev>
In-Reply-To: <51809.patch.f9b16e60daa0@nixpkgs.nixlore.dev>
References: <51809@nixpkgs.nixlore.dev> <51809.patch.f9b16e60daa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51809#discussion_r240100177
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
> @@ -16,14 +16,14 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [ protobuf google_apputils ];
>    buildInputs = [ google_apputils pyext ];
>  
> -  patches = [
> +  patches = optional (versionAtLeast python.version "3.7")

```suggestion
  patches = optional (pythonAtLeast "3.7")
```
