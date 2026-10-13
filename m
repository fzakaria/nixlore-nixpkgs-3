From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: add check for invalid configuration
Date: Tue, 13 Oct 2026 01:07:09 +0000
Message-ID: <546421.rc4253745327@nixpkgs.nixlore.dev>
In-Reply-To: <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
References: <546421@nixpkgs.nixlore.dev> <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546421#discussion_r4253745327
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013010709.YXprB8t3TAvkmGEvoTwtn2xfKS4mXEYlyZwQAIZv7ZU@z>

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -153,6 +157,34 @@ in
> [...]
> +              check_path "$pkg/etc/dbus-1/session.d"
> +              check_path "$pkg/share/dbus-1/session.d"
> +              check_path "$pkg/share/dbus-1/services"
> +
> +              touch $out
> +            '';
> +        in
> +        lib.mkIf cfg.enableConfigCheck (builtins.map dbusConfigCheck cfg.packages);

Using the version of `map` in `lib` [seems to be encouraged](https://discourse.nixos.org/t/when-is-a-nix-builtin-function-builtins-considered-ready-to-be-used-inside-nixpkgs/35369/2).
