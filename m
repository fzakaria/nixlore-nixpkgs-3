From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libratbag: init at v0.9.903
Date: Fri, 14 Sep 2018 11:38:21 +0000
Message-ID: <46274.rc217684220@nixpkgs.nixlore.dev>
In-Reply-To: <46274.rc217359889@nixpkgs.nixlore.dev>
References: <46274@nixpkgs.nixlore.dev> <46274.rc217359889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46274#discussion_r217684220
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

It does, only the servcie file does not have `wantedBy`. You can do `systemd.services.ratbagd.wantedBy = [ "multi-user.target" ];`, which will add the key to the [override](https://www.freedesktop.org/software/systemd/man/systemd.unit.html#id-1.14.3).

I wonder why the upstream service does not have that, though – maybe the daemon is supposed to be launched using a different method.
