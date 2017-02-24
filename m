From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sha1collisiondetection: init -> unstable-2017-02-21
Date: Fri, 24 Feb 2017 16:22:37 +0000
Message-ID: <23114.rc102975570@nixpkgs.nixlore.dev>
In-Reply-To: <23114.rc102794821@nixpkgs.nixlore.dev>
References: <23114@nixpkgs.nixlore.dev> <23114.rc102794821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23114#discussion_r102975570
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sha1collisiondetection/default.nix b/pkgs/tools/security/sha1collisiondetection/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, fetchFromGitHub, libtool }:
> +
> +stdenv.mkDerivation  rec {
> +  pname = "sha1collisiondetection";
> +  version = "git-20170221";

sha1 has been known to be suspect since 2005. It's difficult to see how the recent announcement changes anything, as concerns using sha1 by itself for anything other than detecting accidental corruption.
