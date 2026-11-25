From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Wed, 25 Nov 2026 21:18:13 +0000
Message-ID: <566470.rc4700983555@nixpkgs.nixlore.dev>
In-Reply-To: <566470.rc4668474370@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.rc4668474370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4700983555
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125211813.Fydbg3xfAeTd3hIuQEu62B6npmzBtDeUSRyS0qMWdvQ@z>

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

https://github.com/NixOS/nixpkgs/pull/592653
