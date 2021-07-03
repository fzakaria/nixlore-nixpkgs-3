From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openttd `nml` and `grfcodec` tools
Date: Sat, 03 Jul 2021 21:54:51 +0000
Message-ID: <85698.rc663413434@nixpkgs.nixlore.dev>
In-Reply-To: <85698.rc663395839@nixpkgs.nixlore.dev>
References: <85698@nixpkgs.nixlore.dev> <85698.rc663395839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85698#discussion_r663413434
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/grfcodec.nix b/pkgs/games/openttd/grfcodec.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, lib, fetchFromGitHub, boost, cmake, git }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "openttd-grfcodec";
> +  version = "6.0.6+git20210310";

Done, although I find the use of "unstable-{date}" rather than "{basever}-{date}" (which is used elsewhere in nixpkgs) objectionable, since it doesn't sort cleanly with the release versions.
