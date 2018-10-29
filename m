From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: prepare for python3 switch
Date: Mon, 29 Oct 2018 14:13:11 +0000
Message-ID: <48695.rc228941168@nixpkgs.nixlore.dev>
In-Reply-To: <48695.patch.74a9f06a0fb9@nixpkgs.nixlore.dev>
References: <48695@nixpkgs.nixlore.dev> <48695.patch.74a9f06a0fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48695#discussion_r228941168
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -1,30 +1,39 @@
> [...]
> +
>  let
> -  matrix-angular-sdk = python2Packages.buildPythonPackage rec {
> -    name = "matrix-angular-sdk-${version}";
> -    version = "0.6.8";
> +  py = python2.override {
> +    packageOverrides = self: super: {
> +      matrix-angular-sdk = super.buildPythonPackage rec {

```suggestion
      matrix-angular-sdk = self.buildPythonPackage rec {
```
