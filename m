From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rspamd: Multiple workers, extraConfig priority & postfix integration
Date: Thu, 08 Nov 2018 23:17:58 +0000
Message-ID: <49809.rc232095814@nixpkgs.nixlore.dev>
In-Reply-To: <49809.patch.e01605be1539@nixpkgs.nixlore.dev>
References: <49809@nixpkgs.nixlore.dev> <49809.patch.e01605be1539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49809#discussion_r232095814
X-GitHub-Login: fpletz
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

Note that when using the proxy worker with postfix, the normal worker isn't strictly needed. We might want do drop it here.
