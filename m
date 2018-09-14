From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libratbag: init at v0.9.903
Date: Fri, 14 Sep 2018 08:11:51 +0000
Message-ID: <46274.rc217632516@nixpkgs.nixlore.dev>
In-Reply-To: <46274.rc217359889@nixpkgs.nixlore.dev>
References: <46274@nixpkgs.nixlore.dev> <46274.rc217359889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46274#discussion_r217632516
X-GitHub-Login: mvnetbiz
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

I couldn't figure out of that actually used the packages own unit file. It didn't seem to work for me when I removed my own definition. Is there a way to point it to where the build outputs it?
