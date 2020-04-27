From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-gitignore: update to v3.0.2 (mostly compatible changes)
Date: Mon, 27 Apr 2020 09:18:01 +0000
Message-ID: <78371.rc415649303@nixpkgs.nixlore.dev>
In-Reply-To: <78371.patch.e54c5b6e1e84@nixpkgs.nixlore.dev>
References: <78371@nixpkgs.nixlore.dev> <78371.patch.e54c5b6e1e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78371#discussion_r415649303
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nix-gitignore/default.nix b/pkgs/build-support/nix-gitignore/default.nix
> @@ -147,22 +147,27 @@ in rec {
> [...]
>  
> -  withGitignoreFile = patterns: root:
> -    lib.toList patterns ++ [(root + "/.gitignore")];
> +  withGitIgnoredFilesAndDirs = patterns: root:
> +    lib.toList patterns ++ [(root + "/.gitignore") (".git")];
>  
> -  withRecursiveGitignoreFile = patterns: root:
> +  withRecursiveGitIgnoredFilesAndDirs = patterns: root:

Are these renames necessary? To me, it feels like that would break compatibility with existing code for no good reason.

But since you already renamed them in the repo, maybe it would be good to rename for consistency. Perhaps we could at least add an alias for some time, with a warning (using `lib.warn`) to make transitioning easier?
