From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/t3code: init
Date: Mon, 23 Nov 2026 16:11:57 +0000
Message-ID: <566470.rc4668474370@nixpkgs.nixlore.dev>
In-Reply-To: <566470.patch.75d2c513797d@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.patch.75d2c513797d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4668474370
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123161157.IzyRWSwuKjt-FiK4yom-I6bks7A-LzjHgilQLWtIwzI@z>

> diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
> @@ -0,0 +1,100 @@
> [...]
> +    # A user unit, as upstream installs it, so agents get their own scopes in the user's systemd manager.
> +    systemd.user.services.t3code = {
> +      description = "T3 Code server";
> +      wantedBy = [ "default.target" ];
> +      startLimitIntervalSec = 300;
> +      startLimitBurst = 5;
> +      unitConfig.ConditionUser = cfg.user;
> +      environment.T3CODE_TELEMETRY_ENABLED = lib.mkDefault "false";

telemetry disabled differs from packaging, upstream and home-manager module. (upstream defaults to enabled, both package and hm module don't touch it afaict)

maintainers probably should decide on what to default to?
