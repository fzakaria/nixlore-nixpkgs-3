From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Wed, 29 Apr 2020 23:29:00 +0000
Message-ID: <82920.rc417670726@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc411206141@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc411206141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r417670726
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,503 @@
> [...]
> +    systemd.services.prosody.serviceConfig = mkIf cfg.prosody.enable {
> +      EnvironmentFile = [ "/var/lib/jitsi-meet/secrets" ];
> +      SupplementaryGroups = [ "jitsi-meet" ];
> +    };
> +
> +    users.groups.jitsi-meet = {};
> +    systemd.tmpfiles.rules = [
> +      "d '/var/lib/jitsi-meet' 0750 root jitsi-meet - -"

True, but as we enable `DynamicUser` wouldn't it cause the owner of the directory to depend on the order in which the services start?

Probably not a problem but it feels wrong.
