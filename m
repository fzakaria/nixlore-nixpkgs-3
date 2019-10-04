From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia: init at 2.1_beta5
Date: Fri, 04 Oct 2019 21:47:54 +0000
Message-ID: <70389.rc331697626@nixpkgs.nixlore.dev>
In-Reply-To: <70389.rc331697138@nixpkgs.nixlore.dev>
References: <70389@nixpkgs.nixlore.dev> <70389.rc331697138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70389#discussion_r331697626
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5008,6 +5008,11 @@ in {
>  
>    transitions = callPackage ../development/python-modules/transitions { };
>  
> +  essentia = (toPythonModule (pkgs.essentia.override {
> +    pythonPackages = python;

Also, since the package set is for a particular version, you'd also need to pass `python` here as well.
