From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkvm: init from https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git
Date: Tue, 23 Jun 2020 20:34:26 +0000
Message-ID: <72699.rc444490477@nixpkgs.nixlore.dev>
In-Reply-To: <72699.patch.88a64f266bfb@nixpkgs.nixlore.dev>
References: <72699@nixpkgs.nixlore.dev> <72699.patch.88a64f266bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72699#discussion_r444490477
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kvmtool/default.nix b/pkgs/os-specific/linux/kvmtool/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, fetchgit, libbfd, zlib, libaio, glibc }:
> +
> +stdenv.mkDerivation {
> +  name = "kvmtool";

This should be `pname` (or include the version.)

> Specifying a name and a src is the absolute minimum Nix requires. For convenience, you can also use pname and version attributes and mkDerivation will automatically set name to "${pname}-${version}" by default. Since RFC 0035, this is preferred for packages in Nixpkgs
 — https://nixos.org/nixpkgs/manual/#sec-using-stdenv

This is for `nix-env`, where it only looks at the `name` field of derivations to distinguish between versions.
