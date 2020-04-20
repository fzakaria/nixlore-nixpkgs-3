From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 08:51:52 +0000
Message-ID: <82920.rc411206141@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r411206141
X-GitHub-Login: flokli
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

If you use `StateDirectory` and `StateDirectoryMode` on all units running as the `jitsi-meet` group, you should be able to drop that line.
