From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: add check for invalid configuration
Date: Sat, 17 Oct 2026 00:22:46 +0000
Message-ID: <546421.rc4300464280@nixpkgs.nixlore.dev>
In-Reply-To: <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
References: <546421@nixpkgs.nixlore.dev> <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546421#discussion_r4300464280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261017002246.oXHMgeo-cQdMP4Wv0-kCuUHbub-WnkRM1Q265kWU184@z>

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -153,6 +157,43 @@ in
> [...]
> +
> +      # ensure that all the imported dbus configurations are at least valid XML
> +      system.checks = lib.mkIf cfg.enableConfigCheck [
> +        (pkgs.runCommand "check-dbus-config"
> +          {
> +            inherit (cfg) packages;
> +            inherit configDir;
> +            nativeBuildInputs = [ pkgs.libxml2 ];

For this to be cross we either need to use buildPackages or callPackage, right?
