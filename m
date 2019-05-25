From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-sam-cli: 0.14.2 -> 0.16.1
Date: Sat, 25 May 2019 12:02:20 +0000
Message-ID: <62011.rc287560852@nixpkgs.nixlore.dev>
In-Reply-To: <62011.rc287559723@nixpkgs.nixlore.dev>
References: <62011@nixpkgs.nixlore.dev> <62011.rc287559723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62011#discussion_r287560852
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

a) check (yourself/with upstream) whether it actually does work with the version we use, and if so patch it
b) if it does not work, then the module is unfortunately broken. Even so, an application can choose to perform the override as is done here
