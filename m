From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libratbag: init at v0.9.903
Date: Thu, 13 Sep 2018 12:12:44 +0000
Message-ID: <46274.rc217359889@nixpkgs.nixlore.dev>
In-Reply-To: <46274.patch.9a859fb7f9fc@nixpkgs.nixlore.dev>
References: <46274@nixpkgs.nixlore.dev> <46274.patch.9a859fb7f9fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46274#discussion_r217359889
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/ratbagd.nix b/nixos/modules/services/hardware/ratbagd.nix
> @@ -0,0 +1,41 @@
> [...]
> +  config = mkIf cfg.enable {
> +    services.dbus.packages = [ pkgs.libratbag ];
> +
> +    # Give users access to the "ratbagctl" tool
> +    environment.systemPackages = [ pkgs.libratbag ];
> +
> +    systemd.packages = [ pkgs.libratbag ];
> +    systemd.services.ratbagd = {

Why did you keep this? It should already be specified in the service file in the package, which is installed by the `systemd.packages` option.
