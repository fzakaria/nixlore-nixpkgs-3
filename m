From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Wed, 05 Feb 2020 21:34:15 +0000
Message-ID: <74091.rc375520410@nixpkgs.nixlore.dev>
In-Reply-To: <74091.patch.540255af05ab@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev> <74091.patch.540255af05ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#discussion_r375520410
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mlflow-server/default.nix b/pkgs/servers/mlflow-server/default.nix
> @@ -0,0 +1,37 @@
> +{lib, python, writeText}:
> +
> +let
> +  py = python.pkgs;
> +in
> +py.toPythonApplication 
> +  (py.mlflow.overrideAttrs(old: rec {

`overridePythonAttrs`
