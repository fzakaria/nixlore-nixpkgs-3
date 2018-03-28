From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.nipype: fix build
Date: Wed, 28 Mar 2018 00:41:56 +0000
Message-ID: <37952.rc177612393@nixpkgs.nixlore.dev>
In-Reply-To: <37952.rc177608552@nixpkgs.nixlore.dev>
References: <37952@nixpkgs.nixlore.dev> <37952.rc177608552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37952#discussion_r177612393
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nipype/default.nix b/pkgs/development/python-modules/nipype/default.nix
> @@ -36,6 +36,10 @@ buildPythonPackage rec {
>      sha256 = "47f62fda3d6b9a37aa407a6b78c80e91240aa71e61191ed00da68b02839fe258";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace "nipype/info.py" --replace "PROV_VERSION = '1.5.0'" "PROV_VERSION = '1.5.2'"

do we really want to drop dependency constraints in upstream repos? I guess that this makes it easier to spot possible issues related to a hypotehtical bump of `pythonPackages.prov`.
