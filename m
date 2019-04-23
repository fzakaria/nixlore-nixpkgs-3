From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 03:48:08 +0000
Message-ID: <55413.rc277509591@nixpkgs.nixlore.dev>
In-Reply-To: <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277509591
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +
> +  configFile = pkgs.writeText "bitwarden_rs.env" (concatMapStrings (s: s + "\n") (
> +    (concatLists (mapAttrsToList (name: value:
> +      if value != null then [ "${nameToKey name}=${if isBool value then boolToString value else toString value}" ] else []
> +    ) (cfg.config // {
> +      inherit (cfg) dataFolder;
> +      webVaultEnabled = cfg.enableWebVault;
> +      webSocketEnabled = cfg.enableWebsocket;

You can set these defaults in the `config` section of this module as well (unless I'm missing something)
