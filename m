From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tamzen: init at 1.11.4
Date: Fri, 15 May 2020 17:54:55 +0000
Message-ID: <87842.rc425959624@nixpkgs.nixlore.dev>
In-Reply-To: <87842.patch.c7551f47c279@nixpkgs.nixlore.dev>
References: <87842@nixpkgs.nixlore.dev> <87842.patch.c7551f47c279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87842#discussion_r425959624
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/tamzen/default.nix b/pkgs/data/fonts/tamzen/default.nix
> @@ -0,0 +1,49 @@
> +{ fetchFromGitHub, fontforge, mkfontscale, stdenv }:
> +
> +let
> +  version = "1.11.4";
> +in stdenv.mkDerivation {
> +  pname = "tamzen-font";
> +  inherit version;

use recursive attr set
```suggestion
stdenv.mkDerivation rec {
  pname = "tamzen-font";
  version = "1.11.4";
```
