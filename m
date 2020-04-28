From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libpsm2: init at 11.2.156
Date: Tue, 28 Apr 2020 06:37:36 +0000
Message-ID: <85920.rc416364559@nixpkgs.nixlore.dev>
In-Reply-To: <85920.rc415896950@nixpkgs.nixlore.dev>
References: <85920@nixpkgs.nixlore.dev> <85920.rc415896950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85920#discussion_r416364559
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/opa-psm2/default.nix b/pkgs/os-specific/linux/opa-psm2/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchFromGitHub, numactl, pkgconfig }:
> +
> +stdenv.mkDerivation rec {
> +  name = "opa-psm2-${version}";
> +  version = "10_10_1_0_36";

OK!
- now called libpsm2
- upgraded to the newest version, and using the psm tag instead of the ifs version
- created an ifs_version for the download
