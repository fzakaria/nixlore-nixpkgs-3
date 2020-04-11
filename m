From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 11 Apr 2020 20:52:09 +0000
Message-ID: <82920.rc407109704@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r407109704
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,497 @@
> [...]
> +      EnvironmentFile = [ "${dataDir}/secrets" ];
> +      SupplementaryGroups = [ "jitsi-meet" ];
> +    };
> +
> +    users.groups.jitsi-meet = {};
> +    systemd.tmpfiles.rules = [
> +      "d '${dataDir}' 0750 root jitsi-meet - -"
> +    ];

We can use `StateDirectory` and `StateDirectoryMode` inside one or multiple units to set this up, as it's relative to `/var/lib`.
