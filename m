From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttygif init at 1.4.0
Date: Sat, 12 Oct 2019 01:53:47 +0000
Message-ID: <71007.rc334215200@nixpkgs.nixlore.dev>
In-Reply-To: <71007.patch.9f9bd573fe90@nixpkgs.nixlore.dev>
References: <71007@nixpkgs.nixlore.dev> <71007.patch.9f9bd573fe90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71007#discussion_r334215200
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ttygif/default.nix b/pkgs/tools/misc/ttygif/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ttygif";
> +  version = "1.4.0";
> +
> +  src = fetchurl {

The fetchFromGitHub helper is usually prefered. It's especially helpful if we want to select commits off master.
```
  src = fetchFromGitHub {
    owner = "icholy";
    repo = pname;
    rev = version;
    sha256 = "0apf7j6291rgv4s7c58cjq284ldc3scsws0003wdqayyr9fxr8vc";
  };
```
