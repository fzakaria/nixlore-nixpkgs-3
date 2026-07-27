From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: add check for invalid configuration
Date: Mon, 27 Jul 2026 20:23:56 +0000
Message-ID: <546421.rc3660645658@nixpkgs.nixlore.dev>
In-Reply-To: <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
References: <546421@nixpkgs.nixlore.dev> <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546421#discussion_r3660645658
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260727202356.t4O5W0ixH6iUF2yRjUe8E-Epq9UznBoTBHpY4bvtSCU@z>

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -59,6 +59,10 @@ in
>          '';
>        };
>  
> +      enableConfigCheck = lib.mkEnableOption "checking the config during build time" // {
> +        default = true;

This probably needs to be included in the release notes
