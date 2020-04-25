From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] khal: standardize derivation
Date: Sat, 25 Apr 2020 20:04:41 +0000
Message-ID: <85993.rc415133786@nixpkgs.nixlore.dev>
In-Reply-To: <85993.patch.00ebca708f39@nixpkgs.nixlore.dev>
References: <85993@nixpkgs.nixlore.dev> <85993.patch.00ebca708f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85993#discussion_r415133786
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -859,6 +859,23 @@ in {
>  
>    kconfiglib = callPackage ../development/python-modules/kconfiglib { };
>  
> +  todoman = disabledIf (!isPy3k) callPackage ../applications/office/todoman {

IIRC:

* `python-packages` can't include anything outside of pkgs/development/python-modules
* `pythonPackages` is for python modules, not for applications
