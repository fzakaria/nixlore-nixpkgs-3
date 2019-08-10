From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.pytest_3: drop
Date: Sat, 10 Aug 2019 11:42:55 +0000
Message-ID: <66376.rc312700183@nixpkgs.nixlore.dev>
In-Reply-To: <66376.patch.fe1cc64c6806@nixpkgs.nixlore.dev>
References: <66376@nixpkgs.nixlore.dev> <66376.patch.fe1cc64c6806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66376#discussion_r312700183
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastpair/default.nix b/pkgs/development/python-modules/fastpair/default.nix
> @@ -11,14 +11,17 @@ buildPythonPackage {
> [...]
> +  checkInputs = [ pytest ];
>  
>    propagatedBuildInputs = [
>      scipy
>    ];
>  
> +  # Does not support pytest 4 https://github.com/carsonfarmer/fastpair/issues/14
> +  doCheck = false;

:(
