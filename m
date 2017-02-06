From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masscan: init at 2016-11-03
Date: Mon, 06 Feb 2017 14:43:15 +0000
Message-ID: <22438.rc99598049@nixpkgs.nixlore.dev>
In-Reply-To: <22438.patch.2e1ccaa31954@nixpkgs.nixlore.dev>
References: <22438@nixpkgs.nixlore.dev> <22438.patch.2e1ccaa31954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22438#discussion_r99598049
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/masscan/default.nix b/pkgs/tools/security/masscan/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub, libpcap }:
> +
> +stdenv.mkDerivation rec {
> +  name = "masscan-${version}";
> +  version = "2017-02-04";

This should be the date of the git commit you're packaging, in this case 2016-11-03.

Also, is there a specific reason to package the master branch instead of a release?
