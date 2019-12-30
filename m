From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden_rs: 1.9.1 -> 1.13.0
Date: Mon, 30 Dec 2019 16:00:55 +0000
Message-ID: <74927.rc362024696@nixpkgs.nixlore.dev>
In-Reply-To: <74927.patch.d611666dad9a@nixpkgs.nixlore.dev>
References: <74927@nixpkgs.nixlore.dev> <74927.patch.d611666dad9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74927#discussion_r362024696
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -69,6 +84,11 @@ in {
>    };
>  
>    config = mkIf cfg.enable {
> +    assertions = [{
> +      assertion = cfg.backupDir != null -> elem cfg.dbBackend supportedBackupBackends;

The second part of the assertion is always true atm as the only allowed value (which is also the default) is `sqlite` which makes the condition always true.
