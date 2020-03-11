From: "grafin" <grafin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nemu: init at 2.6.0
Date: Wed, 11 Mar 2020 13:14:24 +0000
Message-ID: <82004.rc390959946@nixpkgs.nixlore.dev>
In-Reply-To: <82004.rc389348861@nixpkgs.nixlore.dev>
References: <82004@nixpkgs.nixlore.dev> <82004.rc389348861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82004#discussion_r390959946
X-GitHub-Login: grafin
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

We updated our CMakeLists.txt
https://github.com/nemuTUI/nemu/commit/a3f179abd62ed23ccb8de2f79820aee2791767cf

Can you guys check if it's ok in current state, if so, we can make a new release for your package
