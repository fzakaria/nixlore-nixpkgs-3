From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skaffold: 0.16.0 -> 0.18.0
Date: Fri, 23 Nov 2018 08:43:45 +0000
Message-ID: <50922.rc235871539@nixpkgs.nixlore.dev>
In-Reply-To: <50922.rc235817469@nixpkgs.nixlore.dev>
References: <50922@nixpkgs.nixlore.dev> <50922.rc235817469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50922#discussion_r235871539
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/skaffold/default.nix b/pkgs/development/tools/skaffold/default.nix
> @@ -2,9 +2,9 @@
>  
>  buildGoPackage rec {
>    name = "skaffold-${version}";
> -  version = "0.16.0";
> +  version = "0.18.0";
>    # rev is the 0.16.0 commit, mainly for skaffold version command output
> -  rev = "78e443973ee7475ee66d227431596351cf5e2caf";
> +  rev = "34651689be78b2c6bcfbace5072b00b93661f895";

Ah I see. A nicer way to do this may be to use `git rev-parse HEAD` to get the current commit hash. For that you'd need to switch from `fetchFromGitHub` to `fetchgit` with the `leaveDotGit` option though to leave the git meta info intact.

If you don't want to do that, I'm fine with merging as-is. Let me know.
