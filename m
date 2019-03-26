From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.minio: init at 4.0.11
Date: Tue, 26 Mar 2019 06:49:26 +0000
Message-ID: <54972.rc268960609@nixpkgs.nixlore.dev>
In-Reply-To: <54972.patch.364cbd088ef5@nixpkgs.nixlore.dev>
References: <54972@nixpkgs.nixlore.dev> <54972.patch.364cbd088ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54972#discussion_r268960609
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/minio.nix b/nixos/tests/minio.nix
> @@ -1,4 +1,24 @@
> -import ./make-test.nix ({ pkgs, ...} : {
> +import ./make-test.nix ({ pkgs, ...} :
> +let
> +    accessKey = "BKIKJAA5BMMU2RHO6IBB";
> +    secretKey = "V7f1CwQqAcwo80UEIJEjc5gVQUSSx5ohQ9GSrr12";
> +    minioPythonScript = pkgs.writeScript "minio-test.py" ''
> +      #! ${pkgs.python3.withPackages(ps: [ ps.minio ])}/bin/python

```suggestion
      #! ${(pkgs.python3.withPackages (ps: [ ps.minio ])}).interpreter}
```
