From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rspamd: Multiple workers, extraConfig priority & postfix integration
Date: Fri, 09 Nov 2018 00:33:16 +0000
Message-ID: <49809.rc232109760@nixpkgs.nixlore.dev>
In-Reply-To: <49809.rc232095814@nixpkgs.nixlore.dev>
References: <49809@nixpkgs.nixlore.dev> <49809.rc232095814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49809#discussion_r232109760
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -284,22 +302,65 @@ in
> [...]
>  
>  
>    ###### implementation
>  
>    config = mkIf cfg.enable {
> +    services.rspamd.overrides = configOverrides;
> +    services.rspamd.workers = mkIf cfg.postfix.enable {
> +      normal = {};

You are right it is not needed so I have removed it.
