From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sun, 22 Mar 2020 15:25:37 +0000
Message-ID: <82920.rc396105936@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc396030122@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc396030122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r396105936
X-GitHub-Login: mmilata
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

Indeed, the `jicofo` service requires an admin user: https://github.com/jitsi/jicofo#manual-prosody-configuration
