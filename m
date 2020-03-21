From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 21 Mar 2020 21:19:16 +0000
Message-ID: <82920.rc396030122@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r396030122
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jitsi-meet.nix b/nixos/modules/services/networking/jitsi-meet.nix
> @@ -0,0 +1,354 @@
> [...]
> +      '';
> +      virtualHosts.${cfg.hostname} = {
> +        enabled = true;
> +        domain = cfg.hostname;
> +        extraConfig = ''
> +          authentication = "anonymous"
> +          c2s_require_encryption = false
> +          admins = { "focus@auth.${cfg.hostname}" }

Is that a predefined local user that must exist? I am not sure why `focus@` is there.
