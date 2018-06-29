From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update rspamd
Date: Fri, 29 Jun 2018 12:17:54 +0000
Message-ID: <40434.rc199140526@nixpkgs.nixlore.dev>
In-Reply-To: <40434.patch.87957763d11a@nixpkgs.nixlore.dev>
References: <40434@nixpkgs.nixlore.dev> <40434.patch.87957763d11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40434#discussion_r199140526
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -294,20 +319,44 @@ in
> [...]
>  
>      systemd.services.rspamd = {
>        description = "Rspamd Service";
>  
>        wantedBy = mkIf (!cfg.socketActivation) [ "multi-user.target" ];
> -      after = [ "network.target" ] ++
> -       (if cfg.socketActivation then allSocketNames else []);
> -      requires = mkIf cfg.socketActivation allSocketNames;

Why remove these? In your commit message you mention that service dependencies where changed to counteract the sockets getting deleted but that problem is fixed further down by not setting `RuntimeDirectory`
