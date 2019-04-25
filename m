From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmount: init at 1.0.1
Date: Thu, 25 Apr 2019 10:50:09 +0000
Message-ID: <60204.rc278496787@nixpkgs.nixlore.dev>
In-Reply-To: <60204.patch.08e00e63956d@nixpkgs.nixlore.dev>
References: <60204@nixpkgs.nixlore.dev> <60204.patch.08e00e63956d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60204#discussion_r278496787
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/rmount/default.nix b/pkgs/tools/filesystems/rmount/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, nmap, jq, cifs-utils, sshfs, fetchFromGitHub, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +
> +  pname   = "rmount";
> +  version = "1.0.1";
> +  name    = "rmount-${version}";

I should have clarified on the original PR: with `pname` and `version` set, `name` is no longer required, as name is always declared as `name = "${pname}-${version}";`
