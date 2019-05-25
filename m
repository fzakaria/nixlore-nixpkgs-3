From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-sam-cli: 0.14.2 -> 0.16.1
Date: Sat, 25 May 2019 11:18:58 +0000
Message-ID: <62011.rc287559723@nixpkgs.nixlore.dev>
In-Reply-To: <62011.patch.2da548f85699@nixpkgs.nixlore.dev>
References: <62011@nixpkgs.nixlore.dev> <62011.patch.2da548f85699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62011#discussion_r287559723
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serverlessrepo/default.nix b/pkgs/development/python-modules/serverlessrepo/default.nix
> @@ -1,13 +1,24 @@
> [...]
> -, mock
> +, python
>  }:
>  
> +let
> +  py = python.override {
> +    packageOverrides = self: super: {
> +      pyyaml = super.pyyaml.overridePythonAttrs (oldAttrs: rec {

overriding a Python library inside `python-packages.nix` is going to cause trouble when composing an env consisting of the original version and the overridden version
