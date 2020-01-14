From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Re-revert "awscli: Get rid of runtime -dev dependencies""
Date: Tue, 14 Jan 2020 15:55:28 +0000
Message-ID: <77686.rc366420253@nixpkgs.nixlore.dev>
In-Reply-To: <77686.rc366409206@nixpkgs.nixlore.dev>
References: <77686@nixpkgs.nixlore.dev> <77686.rc366409206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77686#discussion_r366420253
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/s3transfer/default.nix b/pkgs/development/python-modules/s3transfer/default.nix
> @@ -21,7 +21,7 @@ buildPythonPackage rec {
>      sha256 = "6efc926738a3cd576c2a79725fed9afde92378aa5c6a957e3af010cb019fac9d";
>    };
>  
> -  outputs = [ "out" "dev" ];
> +  foo = 1;

It was in the original version of the file, i.e. before c8bc18bcc2, but we almost surely don't want it.

EDIT: my involvement in this whole commit was just moving it from master to staging, so basically none.  I see the original author (Eelco) was pinged already.
