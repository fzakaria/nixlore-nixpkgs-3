From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 08:50:08 +0000
Message-ID: <82920.rc411205032@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r411205032
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,503 @@
> [...]
> +        ping = mkDefault true;
> +        roster = mkDefault true;
> +        saslauth = mkDefault true;
> +        tls = mkDefault true;
> +      };
> +      extraModules = [ "pubsub" ];
> +      extraConfig = ''
> +        certificates = "${config.services.prosody.dataDir}"

This makes it pretty hard to use acme certificates here, as we hardcode the location to dataDir.

IMHO, these things should be made more configurable in the prosody module, before using it here.
