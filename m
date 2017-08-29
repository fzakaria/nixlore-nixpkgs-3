From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awsebcli: init at 3.10.5
Date: Tue, 29 Aug 2017 08:05:16 +0000
Message-ID: <28428.rc135720101@nixpkgs.nixlore.dev>
In-Reply-To: <28428.rc135718187@nixpkgs.nixlore.dev>
References: <28428@nixpkgs.nixlore.dev> <28428.rc135718187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28428#discussion_r135720101
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
> @@ -0,0 +1,94 @@
> +{ stdenv, fetchurl, pythonPackages }:
> +let
> +  botocore = pythonPackages.botocore.overrideAttrs (oldAttrs: rec {

Furthermore, due to the amount of overrides and the possible need of doing deep overrides, i suggest overriding the package set. E.g.

```
let

  mypython = python.override { 
    packageOverrides = self: super: {
      botocore = super.botocore.overridePythonAttrs (oldAttrs: {
        ...
      });  
      docker = super.docker.overridePythonAttrs( oldAttrs: {
        ...
      });
    };
  };
in ...
```
