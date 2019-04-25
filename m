From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pydf: init at 12
Date: Thu, 25 Apr 2019 22:38:52 +0000
Message-ID: <60236.rc278757195@nixpkgs.nixlore.dev>
In-Reply-To: <60236.patch.4eaada7e220e@nixpkgs.nixlore.dev>
References: <60236@nixpkgs.nixlore.dev> <60236.patch.4eaada7e220e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60236#discussion_r278757195
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pydf/default.nix b/pkgs/applications/misc/pydf/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, python3Packages, fetchPypi }:
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "pydf";
> +  version = "12";
> +
> +  src = fetchPypi {

```suggestion
  src = python3Packages.fetchPypi {
```
