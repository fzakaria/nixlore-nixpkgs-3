From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hledger: initial web/api services
Date: Sun, 20 May 2018 13:37:02 +0000
Message-ID: <40777.rc189459960@nixpkgs.nixlore.dev>
In-Reply-To: <40777.rc189446265@nixpkgs.nixlore.dev>
References: <40777@nixpkgs.nixlore.dev> <40777.rc189446265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40777#discussion_r189459960
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hledger.nix b/nixos/modules/services/web-apps/hledger.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +  }) (mkIf cfg.web.enable {
> +    systemd.services.hledger-web = {
> +      description = "hledger-web accounting";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      preStart = ''
> +      touch ${cfg.statePath}/${cfg.stateFileName}

In general I would agree, however for this service it seems that somebody might prefer to read the file from their own home.
