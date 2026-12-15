From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: only refresh hashes in nix-update update step
Date: Tue, 15 Dec 2026 15:02:08 +0000
Message-ID: <601543.rc4931520682@nixpkgs.nixlore.dev>
In-Reply-To: <601543.patch.97fbbcbbae60@nixpkgs.nixlore.dev>
References: <601543@nixpkgs.nixlore.dev> <601543.patch.97fbbcbbae60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601543#discussion_r4931520682
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215150208.Gh_D0mjYS7mv1e6_uMnv5Nyk-OP12B6V8WeOJJO7Yq0@z>

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -275,13 +274,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    passthru.updateScript = _experimental-update-script-combinators.sequence [
>      ./update-build-commit.sh
> -    (nix-update-script {
> -      extraArgs = [

Why move this to the update script? I think you just want to update the arguments here.
