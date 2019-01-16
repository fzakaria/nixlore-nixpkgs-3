From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conan: 1.6.0 -> 1.11.2
Date: Wed, 16 Jan 2019 09:43:26 +0000
Message-ID: <53380.rc248211192@nixpkgs.nixlore.dev>
In-Reply-To: <53380.patch.efe4a6d205cd@nixpkgs.nixlore.dev>
References: <53380@nixpkgs.nixlore.dev> <53380.patch.efe4a6d205cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53380#discussion_r248211192
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
> @@ -1,80 +1,73 @@
> [...]
>  let newPython = python3.override {
>    packageOverrides = self: super: {
>      distro = super.distro.overridePythonAttrs (oldAttrs: rec {
> -      version = "1.1.0";
> +      version = "1.2.0";
>        src = oldAttrs.src.override {
>          inherit version;
>          sha256 = "1vn1db2akw98ybnpns92qi11v94hydwp130s8753k6ikby95883j";

You can't just change the version without changing the hash.
