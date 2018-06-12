From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add git sync
Date: Tue, 12 Jun 2018 07:21:13 +0000
Message-ID: <41876.rc194636518@nixpkgs.nixlore.dev>
In-Reply-To: <41876.rc194606588@nixpkgs.nixlore.dev>
References: <41876@nixpkgs.nixlore.dev> <41876.rc194606588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41876#discussion_r194636518
X-GitHub-Login: jtojnar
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

The version should probably be `unstable-2015-10-24`, see https://nixos.org/nixpkgs/manual/#sec-package-naming.
