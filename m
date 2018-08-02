From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce concept of NixOS support states
Date: Thu, 02 Aug 2018 23:41:23 +0000
Message-ID: <23590.rc207406280@nixpkgs.nixlore.dev>
In-Reply-To: <23590.patch.23e033901618@nixpkgs.nixlore.dev>
References: <23590@nixpkgs.nixlore.dev> <23590.patch.23e033901618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590#discussion_r207406280
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -5,11 +5,12 @@ with lib;
> [...]
> -  gitRepo      = "${toString pkgs.path}/.git";
> -  gitCommitId  = lib.substring 0 7 (commitIdFromGitRepo gitRepo);
> +  releaseFile     = "${toString pkgs.path}/.version";
> +  suffixFile      = "${toString pkgs.path}/.version-suffix";
> +  nixosState      = import "${toString pkgs.path}/.version-state.nix";
> +  revisionFile    = "${toString pkgs.path}/.git-revision";
> +  gitRepo         = "${toString pkgs.path}/.git";
> +  gitCommitId     = lib.substring 0 7 (commitIdFromGitRepo gitRepo);

Nitpicking, but I think the whitespace changes here before `=` aren't necessary.
