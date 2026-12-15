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
Message-ID: <20261215152320.wT9C46QMuKNQVgGbFbm6FLR99e43qgzRA2lOpLgKp6k@z>

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -275,13 +274,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    passthru.updateScript = _experimental-update-script-combinators.sequence [
>      ./update-build-commit.sh
> -    (nix-update-script {
> -      extraArgs = [

Done in 97fbbcb. `nix-update-script` uses `--version=skip`.

Assisted-by: OpenCode (Muse Ember 1.1 Free)
