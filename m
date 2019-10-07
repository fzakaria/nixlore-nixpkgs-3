From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: init at version 2.3.3
Date: Mon, 07 Oct 2019 17:07:51 +0000
Message-ID: <70609.rc332133859@nixpkgs.nixlore.dev>
In-Reply-To: <70609.patch.5c35ad24ff46@nixpkgs.nixlore.dev>
References: <70609@nixpkgs.nixlore.dev> <70609.patch.5c35ad24ff46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70609#discussion_r332133859
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, coreutils, fetchFromGitHub, cmake, meson, ninja, pkg-config, python3, git }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "boxfort-unstable";
> +  version = "2019-09-19";

the pname should just be the name of the package, unstable should go into version
```suggestion
  pname = "boxfort";
  version = "unstable-2019-09-19";
```
