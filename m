From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 08:53:12 +0000
Message-ID: <82920.rc411206991@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r411206991
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,503 @@
> [...]
> +          chmod 640 /var/lib/jitsi-meet/secrets
> +        fi
> +
> +      ''
> +      + optionalString cfg.prosody.enable ''
> +        source /var/lib/jitsi-meet/secrets
> +        ${config.services.prosody.package}/bin/prosodyctl register focus auth.${cfg.hostName} "$JICOFO_USER_SECRET"
> +        ${config.services.prosody.package}/bin/prosodyctl register jvb auth.${cfg.hostName} "$VIDEOBRIDGE_SECRET"

Does this properly update secrets if I change `/var/lib/jitsi-meet/secrets`?
