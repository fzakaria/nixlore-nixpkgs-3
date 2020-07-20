From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g933-utils: init at unstable-2019-08-04
Date: Mon, 20 Jul 2020 20:13:58 +0000
Message-ID: <85398.rc457664980@nixpkgs.nixlore.dev>
In-Reply-To: <85398@nixpkgs.nixlore.dev>
References: <85398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85398#discussion_r457664980
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/g933-utils-unstable/default.nix b/pkgs/tools/misc/g933-utils-unstable/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, udev, pkgconfig }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "g933-utils-unstable";
> +  version = "2019-08-04";

unstable is usually part of the version and not of pname.
```suggestion
  pname = "g933-utils";
  version = "unstable-2019-08-04";
```
