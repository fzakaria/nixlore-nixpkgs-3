From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Google cloud sdk pythonenv
Date: Mon, 09 Sep 2019 13:27:24 +0000
Message-ID: <68348.rc322240950@nixpkgs.nixlore.dev>
In-Reply-To: <68348.rc322131245@nixpkgs.nixlore.dev>
References: <68348@nixpkgs.nixlore.dev> <68348.rc322131245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68348#discussion_r322240950
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
> @@ -13,7 +13,7 @@
>  let
>    pythonInputs = [ cffi cryptography pyopenssl crcmod ]
>                   ++ lib.optional (with-gce) google-compute-engine;
> -  pythonPath = lib.makeSearchPath python.sitePackages pythonInputs;
> +  pythonEnv = python.withPackages (_: pythonInputs);

yet it is in `python-modules.nix`. If it is not usable as a library it should not be here.
