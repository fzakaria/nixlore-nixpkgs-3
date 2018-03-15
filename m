From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: Locally pin deps, enable tests
Date: Thu, 15 Mar 2018 11:48:54 +0000
Message-ID: <37094.rc174756176@nixpkgs.nixlore.dev>
In-Reply-To: <37094.patch.488835ec6e8f@nixpkgs.nixlore.dev>
References: <37094@nixpkgs.nixlore.dev> <37094.patch.488835ec6e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37094#discussion_r174756176
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
> @@ -1,29 +1,60 @@
> [...]
> -buildPythonApplication rec {
> -  version = "1.1.1";
> +{ lib, fetchpatch, python }:
> +
> +let newPython = python.override {
> +  packageOverrides = self: super: {
> +    distro = super.distro.overridePythonAttrs (oldAttrs: rec {
> +      version = "1.1.0";

Please remove the `name` attribute from distro's and node-semver's `default.nix`. Otherwise, you'd have to override it here too.
