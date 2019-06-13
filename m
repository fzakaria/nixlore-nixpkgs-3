From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clinfo: init at 2.2.18.04.06
Date: Thu, 13 Jun 2019 19:03:44 +0000
Message-ID: <62872.rc293532896@nixpkgs.nixlore.dev>
In-Reply-To: <62872.patch.fc9e3b693831@nixpkgs.nixlore.dev>
References: <62872@nixpkgs.nixlore.dev> <62872.patch.fc9e3b693831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62872#discussion_r293532896
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/clinfo/default.nix b/pkgs/tools/system/clinfo/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchurl, ocl-icd, opencl-headers }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "clinfo";
> +  version = "2.2.18.04.06";
> +
> +  src = fetchurl {

You should use `fetchFromGitHub` here.
