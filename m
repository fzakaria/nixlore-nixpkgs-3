From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsf2flac: init at 0.1Rev54
Date: Wed, 03 Jun 2020 07:45:10 +0000
Message-ID: <74845.rc434371987@nixpkgs.nixlore.dev>
In-Reply-To: <74845.patch.d557de50338e@nixpkgs.nixlore.dev>
References: <74845@nixpkgs.nixlore.dev> <74845.patch.d557de50338e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74845#discussion_r434371987
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dsf2flac/default.nix b/pkgs/applications/audio/dsf2flac/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, boost, flac, id3lib, pkg-config
> +, taglib, zlib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "dsf2flac";
> +  version = "0.1Rev54";

sorry, just noticed this. When not grabbing from an official release, you should use the format "unstable-YYYY-MM-DD". where the date is of the commit.
```suggestion
  version = "unstable-2018-01-01";
```
