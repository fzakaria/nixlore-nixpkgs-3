From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nemu: init at 2.6.0
Date: Sun, 08 Mar 2020 20:54:45 +0000
Message-ID: <82004.rc389404395@nixpkgs.nixlore.dev>
In-Reply-To: <82004.rc389348861@nixpkgs.nixlore.dev>
References: <82004@nixpkgs.nixlore.dev> <82004.rc389348861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82004#discussion_r389404395
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nemu/default.nix b/pkgs/applications/misc/nemu/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    ++ (lib.optional saveVMSupport "-DNM_SAVEVM_SNAPSHOTS=ON")
> +    ++ (lib.optional withVNCClientSupport "-DNM_WITH_VNC_CLIENT=ON")
> +    ++ (lib.optional withSpice "-DNM_WITH_SPICE=ON")
> +    ++ (lib.optional withNetworkMap "-DNM_WITH_NETWORK_MAP=ON")
> +    ++ (lib.optional withDbus "-DNM_WITH_DBUS=ON")
> +    ;
> +
> +  installPhase = ''

In particular, most of these are caused not using GNUInstallDirs cmake module.
