From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Thu, 19 Nov 2026 15:46:11 +0000
Message-ID: <566470.rc4631166041@nixpkgs.nixlore.dev>
In-Reply-To: <566470.patch.c2f4f8000b35@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.patch.c2f4f8000b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4631166041
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119154611.SbVaBLw6oi0Omf0yRSMQB64_TmiZcqbsnSljnjbvUiY@z>

> diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    # A user unit, as upstream installs it, so agents get their own scopes in the user's systemd manager.
> +    systemd.user.services.t3code = {
> +      description = "T3 Code server";
> +      wantedBy = [ "default.target" ];
> +      unitConfig.ConditionUser = cfg.user;
> +      environment.T3CODE_TELEMETRY_ENABLED = lib.mkDefault "false";

match upstream to prevent crash loops

```suggestion
      description = "T3 Code server";
      wantedBy = [ "default.target" ];
      startLimitIntervalSec = 300;
      startLimitBurst = 5;
      unitConfig.ConditionUser = cfg.user;
      environment.T3CODE_TELEMETRY_ENABLED = lib.mkDefault "false";
```
