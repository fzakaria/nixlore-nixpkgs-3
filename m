From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gerrit: init
Date: Mon, 09 Mar 2020 11:28:04 +0000
Message-ID: <82137.rc389602470@nixpkgs.nixlore.dev>
In-Reply-To: <82137.patch.bbb1dac0dfeb@nixpkgs.nixlore.dev>
References: <82137@nixpkgs.nixlore.dev> <82137.patch.bbb1dac0dfeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82137#discussion_r389602470
X-GitHub-Login: yorickvP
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

syslog.target is dead, since [systemd v198](https://github.com/systemd/systemd/blob/1cee1c52833fb6e3829e510109404852a17e5bdd/NEWS#L8931), the `gerrit.socket` ordering [is implied](https://www.freedesktop.org/software/systemd/man/systemd.socket.html#Implicit%20Dependencies)
```suggestion
      after = [ "network.target" ];
```
