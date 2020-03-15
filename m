From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Sun, 15 Mar 2020 21:19:46 +0000
Message-ID: <80447.rc392713800@nixpkgs.nixlore.dev>
In-Reply-To: <80447.rc392708227@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.rc392708227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r392713800
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -657,6 +653,25 @@ in {
>    };
>  
>    config = mkIf cfg.enable {
> +    assertions = [
> +      { assertion = hasLocalPostgresDB -> config.services.postgresql.enable;

Well, one of the reasons for this assertion is to ensure that people with an existing matrix-synapse and a local database don't deploy a config without a postgresql service (that isn't enabled anymore by this module).
