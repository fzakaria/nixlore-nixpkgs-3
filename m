From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: add check for invalid configuration
Date: Tue, 13 Oct 2026 17:36:27 +0000
Message-ID: <546421.rc4261967054@nixpkgs.nixlore.dev>
In-Reply-To: <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
References: <546421@nixpkgs.nixlore.dev> <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546421#discussion_r4261967054
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013173627.mNeoAacqqg2Zl7vTdXf3NXpBuGnlsiFnrKPoTcOiuxU@z>

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -153,6 +157,42 @@ in
> [...]
> +              check_path "$pkg/share/dbus-1/session.d"
> +            }
> +
> +            for pkg in $packages; do
> +              check_pkg "$pkg"
> +            done
> +
> +            check_path "$configDir"

`configDir` has the .conf files in the root.
