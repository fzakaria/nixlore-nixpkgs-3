From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unit: add service unit and update package
Date: Sat, 02 Mar 2019 12:47:50 +0000
Message-ID: <56423.rc261825761@nixpkgs.nixlore.dev>
In-Reply-To: <56423.patch.42a99b1be295@nixpkgs.nixlore.dev>
References: <56423@nixpkgs.nixlore.dev> <56423.patch.42a99b1be295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56423#discussion_r261825761
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.stateDir} 0755 root root - -"
> +      "d ${cfg.logDir} 0755 root root - -"
> +      "d /run/unit 0755 root root - -"

In the case of a hard code path like /run/unit instead of tmpfiles.d you should probably use:
serviceConfig.RuntimeDirectory = "unit";
