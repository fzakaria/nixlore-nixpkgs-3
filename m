From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: apply patch for python 3.7 only when building with it
Date: Mon, 10 Dec 2018 08:44:57 +0000
Message-ID: <51808.rc240121485@nixpkgs.nixlore.dev>
In-Reply-To: <51808.rc240085846@nixpkgs.nixlore.dev>
References: <51808@nixpkgs.nixlore.dev> <51808.rc240085846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51808#discussion_r240121485
X-GitHub-Login: FRidh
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

`isPy37`
