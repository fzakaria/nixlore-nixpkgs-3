From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csv2odf: init at 2.09
Date: Sat, 11 Jan 2020 21:41:23 +0000
Message-ID: <77471.rc365543601@nixpkgs.nixlore.dev>
In-Reply-To: <77471.patch.501eebb07ddb@nixpkgs.nixlore.dev>
References: <77471@nixpkgs.nixlore.dev> <77471.patch.501eebb07ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77471#discussion_r365543601
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/csv2odf/default.nix b/pkgs/applications/office/csv2odf/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, python3, fetchurl }:
> +
> +let
> +  inherit (python3.pkgs) buildPythonApplication;
> +in
> +
> +buildPythonApplication rec {

and just get rid of the let bindings?

```suggestion
python3.pkgs.buildPythonApplication rec {
```
