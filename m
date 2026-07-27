From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: add check for invalid configuration
Date: Mon, 27 Jul 2026 20:23:36 +0000
Message-ID: <546421.rc3660643655@nixpkgs.nixlore.dev>
In-Reply-To: <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
References: <546421@nixpkgs.nixlore.dev> <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546421#discussion_r3660643655
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260727202336.u7Lu9UcDeCUDaZhBe6XuDYtMe_auL8D-Vc3pKBPlq0E@z>

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -153,6 +157,34 @@ in
> [...]
> +        let
> +          dbusConfigCheck =
> +            path:
> +            pkgs.runCommand "check-dbus-config-${path.name}" { } ''
> +              shopt -s nullglob
> +
> +              check_path () {
> +                for path in $1/*.conf; do

`makeDBusConf` only uses `includedir` and operation looks for all `.conf` files in the given directory.
