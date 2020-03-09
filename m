From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gerrit: init
Date: Mon, 09 Mar 2020 12:02:17 +0000
Message-ID: <82137.rc389617038@nixpkgs.nixlore.dev>
In-Reply-To: <82137.patch.bbb1dac0dfeb@nixpkgs.nixlore.dev>
References: <82137@nixpkgs.nixlore.dev> <82137.patch.bbb1dac0dfeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82137#discussion_r389617038
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gerrit.nix b/nixos/modules/services/misc/gerrit.nix
> @@ -0,0 +1,158 @@
> [...]
> +      listenStreams = [ cfg.listenAddress ];
> +    };
> +
> +    systemd.services.gerrit = {
> +      unitConfig.Description = "Gerrit Code Review";
> +      wantedBy = [ "multi-user.target" ];
> +      requires = [ "gerrit.socket" ];
> +      after = [ "gerrit.socket" "syslog.target" "network.target" ];

is the syslog target necessary if gerrit is started with `--console-log`?
```suggestion
      after = [ "gerrit.socket" "network.target" ];
```
