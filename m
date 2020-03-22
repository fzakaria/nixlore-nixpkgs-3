From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sun, 22 Mar 2020 15:49:31 +0000
Message-ID: <82920.rc396108492@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc396030944@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc396030944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r396108492
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jitsi-meet.nix b/nixos/modules/services/networking/jitsi-meet.nix
> @@ -0,0 +1,354 @@
> [...]
> +        chown root:jitsi-meet /etc/jitsi/jicofo/prosody-ca.jks
> +      '';
> +    };
> +
> +    services.nginx = {
> +      enable = true;
> +      virtualHosts.${cfg.hostname} = {
> +        enableACME = true;

I briefly looked, at least two services enable ACME by default: `grocy.nix` and `dokuwiki.nix`. I think these days HTTPS should be used everywhere there's no reason not to, and consider turning it off an advanced configuration that should be done explicitly by the minority of users that require it. Won't force this issue though, I'm the n00b here after all:)
