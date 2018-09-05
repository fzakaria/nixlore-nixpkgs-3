From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.tflearn: 0.2.1 -> 0.3.2
Date: Wed, 05 Sep 2018 15:58:05 +0000
Message-ID: <46102.rc215330043@nixpkgs.nixlore.dev>
In-Reply-To: <46102.patch.03298fb9456d@nixpkgs.nixlore.dev>
References: <46102@nixpkgs.nixlore.dev> <46102.patch.03298fb9456d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46102#discussion_r215330043
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16810,19 +16810,24 @@ EOF
> [...]
> +    version = "0.3.2";
> +    name = "tflearn-${version}";
>  
> -    meta = {
> -      description = "Deep learning library featuring a higher-level API for TensorFlow";
> -      homepage    = "https://github.com/tflearn/tflearn";
> -      license     = licenses.mit;
> +    src = pkgs.fetchurl {

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
