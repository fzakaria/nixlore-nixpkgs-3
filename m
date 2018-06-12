From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add git sync
Date: Tue, 12 Jun 2018 03:32:25 +0000
Message-ID: <41876.rc194606588@nixpkgs.nixlore.dev>
In-Reply-To: <41876.r127809478@nixpkgs.nixlore.dev>
References: <41876@nixpkgs.nixlore.dev> <41876.r127809478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41876#discussion_r194606588
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/git-sync/default.nix b/pkgs/tools/backup/git-sync/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, fetchFromGitHub, coreutils, gnugrep, gnused, makeWrapper, git
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "git-sync";

The version should be part of the name like `"name-${version}"`. In the case of a project like this with no releases, we typically use the date the commit was made Oct 24, 2015, so we'd use `20151024` as the version. This would let us have increasing version numbers when we make updates to the package. (Assuming updates are continuing for this package!)
