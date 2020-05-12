From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yq: 2.8.1 -> 2.9.2
Date: Tue, 12 May 2020 19:40:28 +0000
Message-ID: <73424.rc423987457@nixpkgs.nixlore.dev>
In-Reply-To: <73424.patch.5825ee14b968@nixpkgs.nixlore.dev>
References: <73424@nixpkgs.nixlore.dev> <73424.patch.5825ee14b968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73424#discussion_r423987457
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yq/default.nix b/pkgs/development/tools/yq/default.nix
> @@ -1,17 +1,31 @@
> -{ lib, buildPythonApplication, fetchPypi, pyyaml, xmltodict, jq }:
> +{ lib, buildPythonApplication, fetchPypi
> +, pyyaml, xmltodict, jq, argcomplete
> +, pytest, coverage, flake8, toml
> +}:

Break into separate lines & sort by name, roughly:
```suggestion
{ lib
, buildPythonApplication
, fetchPypi
, argcomplete
, pyyaml
, xmltodict
# Test inputs
, coverage
, flake8
, jq
, pytest
, toml
}:
```
