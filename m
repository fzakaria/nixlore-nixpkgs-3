From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xilinx-bootgen: init at 2019-10-23
Date: Sun, 15 Dec 2019 22:27:06 +0000
Message-ID: <75722.rc358011042@nixpkgs.nixlore.dev>
In-Reply-To: <75722.rc358007804@nixpkgs.nixlore.dev>
References: <75722@nixpkgs.nixlore.dev> <75722.rc358007804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75722#discussion_r358011042
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xilinx-bootgen/default.nix b/pkgs/tools/misc/xilinx-bootgen/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, openssl }:
> +
> +stdenv.mkDerivation {
> +  pname = "xilinx-bootgen";
> +  version = "2019-10-23";

I couldn't find any official release tag in the repository - 2019.2 seems to be inside an ifdef in `version.h` but that version number hasn't changed since d000746f9621000042d9469686ee867d73321c17.

I'll rename it to `unstable-2019-10-23`, looks safer to me.
