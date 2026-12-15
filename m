From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: only refresh hashes in nix-update update step
Date: Tue, 15 Dec 2026 15:23:20 +0000
Message-ID: <601543.rc4931855038@nixpkgs.nixlore.dev>
In-Reply-To: <601543.rc4931520682@nixpkgs.nixlore.dev>
References: <601543@nixpkgs.nixlore.dev> <601543.rc4931520682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601543#discussion_r4931855038
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -275,13 +274,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    passthru.updateScript = _experimental-update-script-combinators.sequence [
>      ./update-build-commit.sh
> -    (nix-update-script {
> -      extraArgs = [

Done in 46c58fad: `nix-update-script` stays in `package.nix`, now with `--version=skip`. `update-build-commit.sh` sets `version` and `buildCommit` from the validated `rust-vX.Y.Z` tag from `/releases/latest`, so `nix-update` only refreshes hashes and does no release discovery.

I tested keeping `--use-github-releases` with `--github-releases-limit 100` through the full update entry point: it rewrote `buildCommit` to `rust-v0.177.4` instead of the commit SHA. The `--version=skip` form updated a downgraded 0.175.0 tree cleanly to 0.177.4, with hashes matching master afterwards.

Assisted-by: OpenCode (Muse Ember 1.1 Free)
