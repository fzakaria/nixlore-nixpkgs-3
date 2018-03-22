From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sasview: init at 4.1.2
Date: Thu, 22 Mar 2018 06:35:59 +0000
Message-ID: <36852.rc176319406@nixpkgs.nixlore.dev>
In-Reply-To: <36852.patch.392def733b61@nixpkgs.nixlore.dev>
References: <36852@nixpkgs.nixlore.dev> <36852.patch.392def733b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36852#discussion_r176319406
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17329,6 +17353,29 @@ in {
>      };
>    };
>  
> +  unittest-xml-reporting = buildPythonPackage rec {

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
