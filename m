From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rdbtools: init at 0.1.14
Date: Fri, 13 Dec 2019 01:47:07 +0000
Message-ID: <68631.rc357453463@nixpkgs.nixlore.dev>
In-Reply-To: <68631.patch.df0ff77a23be@nixpkgs.nixlore.dev>
References: <68631@nixpkgs.nixlore.dev> <68631.patch.df0ff77a23be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68631#discussion_r357453463
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rdbtools/default.nix b/pkgs/development/tools/rdbtools/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, python3Packages }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "rdbtools";
> +  version = "0.1.14";
> +
> +  src = python3Packages.fetchPypi {

```suggestion
  src = python.pkgs.fetchPypi {
```
