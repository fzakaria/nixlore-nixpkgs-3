From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] idsk : init at unstable-2018-02-11
Date: Fri, 16 Feb 2018 17:54:07 +0000
Message-ID: <35045.rc168826528@nixpkgs.nixlore.dev>
In-Reply-To: <35045.patch.5088917402d7@nixpkgs.nixlore.dev>
References: <35045@nixpkgs.nixlore.dev> <35045.patch.5088917402d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35045#discussion_r168826528
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/idsk/default.nix b/pkgs/tools/filesystems/idsk/default.nix
> @@ -0,0 +1,33 @@
> +
> +{ stdenv, fetchFromGitHub, cmake }:
> +
> +stdenv.mkDerivation rec {
> +
> +	pname = "idsk";
> +  version = "0.16";

Where did you find the version number? I'm able to get it from there github.
When then revision is not a release, we have to use `version = "unstable-YYYY-MM-DD"` as mentioned in https://nixos.org/nixpkgs/manual/#sec-package-naming
