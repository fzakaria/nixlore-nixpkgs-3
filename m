From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/t3code: init
Date: Sat, 24 Oct 2026 20:23:40 +0000
Message-ID: <566470.rc4368403190@nixpkgs.nixlore.dev>
In-Reply-To: <566470.patch.91daaee623fc@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.patch.91daaee623fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4368403190
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261024202340.ps-FnkZmn5cuXuQoKKHNBg7WSzWIaOayjkd6t5lZvl4@z>

> diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
> @@ -0,0 +1,80 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.t3code = {
> +      description = "T3 Code server";
> +      wantedBy = [ "multi-user.target" ];
> +      environment.T3CODE_TELEMETRY_ENABLED = lib.mkDefault "false";
> +
> +      serviceConfig = {
> +        User = cfg.user;

Upstream’s `process/agentScope.ts` skips systemd agent scopes when XDG_RUNTIME_DIR is unset, and also requires a reachable user manager. A system service with `User =` alone doesn’t provide those. This appears to disable upstream’s separate agent scopes and their memory limits. Could we preserve that behavior, or document the limitation? Testing a terminal launch before any interactive login would help verify this.
