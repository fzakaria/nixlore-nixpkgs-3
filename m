From: "dhl" <dhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-sam-cli: 0.14.2 -> 0.16.1
Date: Sat, 25 May 2019 12:18:48 +0000
Message-ID: <62011.rc287561171@nixpkgs.nixlore.dev>
In-Reply-To: <62011.rc287559723@nixpkgs.nixlore.dev>
References: <62011@nixpkgs.nixlore.dev> <62011.rc287559723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62011#discussion_r287561171
X-GitHub-Login: dhl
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

Thanks @Fridh. The tests are passing for python 2.7 after patching. Will make another PR after the tests also pass for 3.5, 3.6 and 3.7.

Apologies for the trouble.
