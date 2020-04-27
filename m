From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libpsm2: init at 11.2.156
Date: Mon, 27 Apr 2020 15:11:25 +0000
Message-ID: <85920.rc415897907@nixpkgs.nixlore.dev>
In-Reply-To: <85920@nixpkgs.nixlore.dev>
References: <85920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85920#discussion_r415897907
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/opa-psm2/default.nix b/pkgs/os-specific/linux/opa-psm2/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchFromGitHub, numactl, pkgconfig }:
> +
> +stdenv.mkDerivation rec {
> +  name = "opa-psm2-${version}";

Please use `pname` instead of `name`.
