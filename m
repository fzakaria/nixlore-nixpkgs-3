From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libratbag: init at v0.9.903
Date: Sat, 08 Sep 2018 22:02:08 +0000
Message-ID: <46274.rc216141807@nixpkgs.nixlore.dev>
In-Reply-To: <46274.patch.9a859fb7f9fc@nixpkgs.nixlore.dev>
References: <46274@nixpkgs.nixlore.dev> <46274.patch.9a859fb7f9fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46274#discussion_r216141807
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/ratbagd.nix b/nixos/modules/services/hardware/ratbagd.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    services.dbus.packages = [ pkgs.libratbag ];
> +
> +    # Give users access to the "ratbagctl" tool
> +    environment.systemPackages = [ pkgs.libratbag ];
> +
> +    systemd.services.ratbagd = {

You should be able to use `systemd.packages = [ pkgs.libratbag ];`
