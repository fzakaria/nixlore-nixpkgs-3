From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraria: Wait for daemon to stop
Date: Tue, 07 Aug 2018 19:44:13 +0000
Message-ID: <44631.rc208361220@nixpkgs.nixlore.dev>
In-Reply-To: <44631.patch.943786eccf39@nixpkgs.nixlore.dev>
References: <44631@nixpkgs.nixlore.dev> <44631.patch.943786eccf39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44631#discussion_r208361220
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/terraria.nix b/nixos/modules/services/games/terraria.nix
> @@ -105,14 +115,14 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> -    users.users.terraria = {
> +    users.extraUsers.terraria = {

This change seems unrelated to the PR subject.  It is also somewhat redundant as these options are aliased.
