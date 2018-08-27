From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 10.8.0 -> 11.3.0, gitlab-ee: init at 11.3.0
Date: Mon, 27 Aug 2018 13:11:15 +0000
Message-ID: <45574.rc212969066@nixpkgs.nixlore.dev>
In-Reply-To: <45574.rc212596067@nixpkgs.nixlore.dev>
References: <45574@nixpkgs.nixlore.dev> <45574.rc212596067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45574#discussion_r212969066
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab-shell/default.nix b/pkgs/applications/version-management/gitlab-shell/default.nix
> @@ -1,20 +1,17 @@
> [...]
> +{ stdenv, ruby, bundler, fetchgit, go }:
>  
>  stdenv.mkDerivation rec {
> -  version = "7.1.2";
> +  version = "8.1.1";
>    name = "gitlab-shell-${version}";
>  
> -  srcs = fetchFromGitLab {

Just a brain fart. I somehow managed to read it as fetchFromGithub, which has a stale mirror. I've changed it back, and upgraded workhorse and gitaly.
