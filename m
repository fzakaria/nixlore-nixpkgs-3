From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: add check for invalid configuration
Date: Wed, 14 Oct 2026 04:03:15 +0000
Message-ID: <546421.rc4266643006@nixpkgs.nixlore.dev>
In-Reply-To: <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
References: <546421@nixpkgs.nixlore.dev> <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546421#discussion_r4266643006
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014040315.xhs9pQtoFtpsTem5W6nIP6evRwD28CaX1thrK5yCstQ@z>

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -153,6 +157,42 @@ in
> [...]
> +
> +            for pkg in $packages; do
> +              check_pkg "$pkg"
> +            done
> +
> +            check_path "$configDir"
> +
> +            touch $out

```suggestion
            touch "$out"
```
