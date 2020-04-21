From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 2019.2.0 -> 3000.2
Date: Tue, 21 Apr 2020 05:04:40 +0000
Message-ID: <85561.rc411871616@nixpkgs.nixlore.dev>
In-Reply-To: <85561.patch.435713eac223@nixpkgs.nixlore.dev>
References: <85561@nixpkgs.nixlore.dev> <85561.patch.435713eac223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85561#discussion_r411871616
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
> @@ -1,21 +1,43 @@
> [...]
> +
> +  py = python3.override {
> +    # Put packageOverrides at the start so they are applied after defaultOverrides
> +    packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) defaultOverrides;
> +  };
>  
> -pythonPackages.buildPythonApplication rec {
> +in with py.pkgs; buildPythonApplication rec {

nit: I personally prefer to keep `with`s scoped as small as possible, e.g. to only use it for the `propagatedBuildInputs` and explicitly use `py.pkgs.{buildPythonApplication,fetchPypi}` as done previously
