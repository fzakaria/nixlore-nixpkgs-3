From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sha1collisiondetection: init -> unstable-2017-02-21
Date: Thu, 23 Feb 2017 19:20:38 +0000
Message-ID: <23114.rc102794821@nixpkgs.nixlore.dev>
In-Reply-To: <23114.patch.9fbf32efd8dc@nixpkgs.nixlore.dev>
References: <23114@nixpkgs.nixlore.dev> <23114.patch.9fbf32efd8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23114#discussion_r102794821
X-GitHub-Login: rycee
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

According to the [package naming guidelines](https://nixos.org/nixpkgs/manual/#sec-package-naming) this package should have
```
version = "2017-02-21";
name = "${pname}-unstable-${version}";
```
