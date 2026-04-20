From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Mon, 20 Apr 2026 11:55:27 +0000
Message-ID: <473285.rc3110417697@nixpkgs.nixlore.dev>
In-Reply-To: <473285.patch.466c3abc351b@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.patch.466c3abc351b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r3110417697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260420115527.tnbicSwPyT2STnQ9ZOP5wUiJX6A9Fg1ntIDwjLDLaJw@z>

> diff --git a/nixos/modules/services/web-apps/jelu.nix b/nixos/modules/services/web-apps/jelu.nix
> @@ -0,0 +1,273 @@
> [...]
> +
> +    users.groups = lib.mkIf (cfg.group == "jelu") {
> +      jelu = { };
> +    };
> +
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
> +
> +    systemd.tmpfiles.rules = [

Please use the newer tmpfiles.settings option.
