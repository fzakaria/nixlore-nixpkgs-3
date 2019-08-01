From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Thu, 01 Aug 2019 16:13:34 +0000
Message-ID: <65397.rc309781627@nixpkgs.nixlore.dev>
In-Reply-To: <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r309781627
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +    systemd.services.sympa = {
> +      description = "Sympa mailing list manager";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      wants = sympaSubServices;
> +      before = sympaSubServices;
> +      restartTriggers = [ mainConfig cfg.database.passwordFile ];

No need for this line because you include these files in the `preStart` script, which causes restarts when changed
