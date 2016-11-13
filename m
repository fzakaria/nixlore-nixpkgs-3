From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Matrix Synapse fixes on NixOS 16.09
Date: Sun, 13 Nov 2016 15:23:09 +0000
Message-ID: <20381.rc87714460@nixpkgs.nixlore.dev>
In-Reply-To: <20381.patch.ed8f81df32a9@nixpkgs.nixlore.dev>
References: <20381@nixpkgs.nixlore.dev> <20381.patch.ed8f81df32a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20381#discussion_r87714460
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -522,20 +528,18 @@ in {
> [...]
> -          mkdir -p /var/lib/matrix-synapse
> -          chmod 700 /var/lib/matrix-synapse
> -          chown -R matrix-synapse:matrix-synapse /var/lib/matrix-synapse
> -          ${cfg.package}/bin/homeserver --config-path ${configFile} --keys-directory /var/lib/matrix-synapse/ --generate-keys
> -        fi
> +        ${cfg.package}/bin/homeserver \
> +          --config-path ${configFile} \
> +          --keys-directory /var/lib/matrix-synapse \

Is uid/gid static allocated for this services? Otherwise it might be problematic on reinstallation because of permissions. Or does the service take care of this?
