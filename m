From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sha1collisiondetection: init -> unstable-2017-02-21
Date: Fri, 24 Feb 2017 16:54:55 +0000
Message-ID: <23114.rc102983276@nixpkgs.nixlore.dev>
In-Reply-To: <23114.rc102794821@nixpkgs.nixlore.dev>
References: <23114@nixpkgs.nixlore.dev> <23114.rc102794821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23114#discussion_r102983276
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

Well, the second part of the announcement is that there is now code from the science community that everyone can use to counter all known negative issues with the known weakness - and avoid all suspicion. So this is an actual fix and improvement - by a full and independent reimplementation. For all intents and purposes, this is the 'new' sha1sum and the old one should be removed. It just has a different name, because someone else wrote it. The old sha1sum is broken, the new one is not (and in fact is pretty damage proof). When using the new sha1collisiondetection tool, you are safe against this whole class of attacks. That is new.
