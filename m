From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sha1collisiondetection: init -> unstable-2017-02-21
Date: Thu, 23 Feb 2017 20:01:02 +0000
Message-ID: <23114.rc102804312@nixpkgs.nixlore.dev>
In-Reply-To: <23114.rc102794821@nixpkgs.nixlore.dev>
References: <23114@nixpkgs.nixlore.dev> <23114.rc102794821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23114#discussion_r102804312
X-GitHub-Login: leenaars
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

The idea is that it should generate _exactly_ the same hashes for the 'real' artefacts, but will actually generate another one for manipulated artefacts. The possibility of false positives can be neglected as the probability is smaller than 2^-90.
