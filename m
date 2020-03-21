From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 21 Mar 2020 21:18:03 +0000
Message-ID: <82920.rc396030039@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r396030039
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jitsi-meet.nix b/nixos/modules/services/networking/jitsi-meet.nix
> @@ -0,0 +1,354 @@
> [...]
> +          Contents of the <filename>sip-communicator.properties</filename> configuration file for jicofo.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.prosody = {

I think all these options should be set only through `mkDefault`. Otherwise the user would not be able to override these anymore. Imagine running a prosody server and additionally adding jitsi to it.
