From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: add check for invalid configuration
Date: Tue, 13 Oct 2026 00:54:49 +0000
Message-ID: <546421.rc4253678842@nixpkgs.nixlore.dev>
In-Reply-To: <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
References: <546421@nixpkgs.nixlore.dev> <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546421#discussion_r4253678842
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013005449.5bsTaA38qmFARQzdX8RXa_OPNo4qWpZl89kKztPpSdM@z>

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -153,6 +157,34 @@ in
> [...]
> +                    || (echo "d-bus check failed due to invalid XML" && exit 1)
> +                done
> +              }
> +
> +              pkg="${path}"
> +              check_path "$pkg/etc/dbus-1/system.d"
> +              check_path "$pkg/share/dbus-1/system.d"
> +              check_path "$pkg/share/dbus-1/system-services"

It seems that `$pkg/share/dbus-1/services` and `$pkg/share/dbus-1/system-services` [are only included](https://github.com/NixOS/nixpkgs/blob/6fcc160353f63555b560f25588925133c8f61f2a/pkgs/by-name/ma/makeDBusConf/make-system-conf.xsl#L32) as `servicedir`, and `.conf` files in them should be ignored.
