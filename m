From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Wed, 06 Nov 2019 19:47:12 +0000
Message-ID: <72889.rc343293247@nixpkgs.nixlore.dev>
In-Reply-To: <72889.patch.0cec061c1e21@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.patch.0cec061c1e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r343293247
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
> @@ -0,0 +1,57 @@
> [...]
> +      unitConfig = {
> +        ConditionUser = "!@system";
> +        RefuseManualStart = true;
> +      };
> +      serviceConfig = {
> +        ExecStart = "${pkgs.lorri}/bin/lorri daemon";
> +        PrivateTmp = true;
> +        ProtectSystem = "strict";

Remark: Even more strict would be if we'd have [systemd-confinement](https://github.com/NixOS/nixpkgs/blob/2e52f98ddbe9ddd91f65f8df471d84e1e4077bdf/nixos/modules/security/systemd-confinement.nix) for user units.
