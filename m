From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wirelessInterfaces: Add a missing parameter
Date: Sun, 28 May 2017 06:57:29 +0000
Message-ID: <26170.rc118834337@nixpkgs.nixlore.dev>
In-Reply-To: <26170.patch.b1f56b8b0c87@nixpkgs.nixlore.dev>
References: <26170@nixpkgs.nixlore.dev> <26170.patch.b1f56b8b0c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26170#discussion_r118834337
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1110,7 +1110,7 @@ in
>              '';
>  
>              # Udev script to execute for a new WLAN interface. The script configures the new WLAN interface.
> -            newInterfaceScript = new: pkgs.writeScript "udev-run-script-wlan-interfaces-${new._iName}.sh" ''
> +            newInterfaceScript = device: new: pkgs.writeScript "udev-run-script-wlan-interfaces-${new._iName}.sh" ''

wow, broken since two years.
