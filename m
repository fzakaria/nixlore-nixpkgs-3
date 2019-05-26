From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arangodb: Add arangodb as a NixOS service
Date: Sun, 26 May 2019 19:44:32 +0000
Message-ID: <40167.rc287611636@nixpkgs.nixlore.dev>
In-Reply-To: <40167.patch.29c020286a90@nixpkgs.nixlore.dev>
References: <40167@nixpkgs.nixlore.dev> <40167.patch.29c020286a90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40167#discussion_r287611636
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/arangodb.nix b/nixos/modules/services/databases/arangodb.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  ###### interface
> +
> +  options = {
> +    services.arangodb = {
> +      enable = mkEnableOption "ArangoDB server";
> +
> +      dataDir = mkOption {

There are some nice features of `systemd` you can take advantage of if you hardcode this directory to something like `/var/lib/arangodb`, such as `StateDirectory`.

By no means is this a requirement, but recently I'm asking people to question if they actually provide value to users in adding this option. Sometimes the answer is yes, sometimes no. Up to you to decide.
