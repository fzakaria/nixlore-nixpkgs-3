From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: init at 1.7.0
Date: Wed, 06 May 2020 10:46:52 +0000
Message-ID: <86943.rc420698857@nixpkgs.nixlore.dev>
In-Reply-To: <86943.rc420625027@nixpkgs.nixlore.dev>
References: <86943@nixpkgs.nixlore.dev> <86943.rc420625027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86943#discussion_r420698857
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/betterdiscordctl/default.nix b/pkgs/tools/misc/betterdiscordctl/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, pkgs }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "betterdiscordctl";
> +  version = "1.6.1";

`fetchFromGitHub` fetches releases here, and 1.7.0 does not seem to be released yet. It's preffered to use a stable release, rather than a git rev which we would need to do to include that PR.
