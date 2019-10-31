From: "exFalso" <exFalso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add SGX packages
Date: Thu, 31 Oct 2019 15:51:30 +0000
Message-ID: <71529.rc341219651@nixpkgs.nixlore.dev>
In-Reply-To: <71529.rc339317177@nixpkgs.nixlore.dev>
References: <71529@nixpkgs.nixlore.dev> <71529.rc339317177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529#discussion_r341219651
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/intel-aesmd.nix b/nixos/modules/services/hardware/intel-aesmd.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    users.users.aesmd = {
> +      description = "aesmd user";
> +    };
> +
> +    environment.systemPackages = [ cfg.package ];
> +    systemd.packages = [ cfg.package ];
> +    systemd.services.aesmd.wantedBy = [ "multi-user.target" ];

First time I read about `DynamicUser`. It seems to me this could be done. There's a unix socket that needs to be exposed in `/run` with `RuntimeDirectory`, and the daemon needs access to `/dev/isgx`. I can look into this, but perhaps in an upcoming PR?
