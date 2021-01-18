From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nemu: init at 2.6.0
Date: Mon, 18 Jan 2021 00:06:42 +0000
Message-ID: <82004.rc559260514@nixpkgs.nixlore.dev>
In-Reply-To: <82004.patch.302773e58051@nixpkgs.nixlore.dev>
References: <82004@nixpkgs.nixlore.dev> <82004.patch.302773e58051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82004#discussion_r559260514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nemu/default.nix b/pkgs/applications/misc/nemu/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    ++ (lib.optional debugBuild "-DNM_DEBUG=ON")
> +    ++ (lib.optional ovfSupport "-DNM_WITH_OVF_SUPPORT=ON")
> +    ++ (lib.optional saveVMSupport "-DNM_SAVEVM_SNAPSHOTS=ON")
> +    ++ (lib.optional withVNCClientSupport "-DNM_WITH_VNC_CLIENT=ON")
> +    ++ (lib.optional withSpice "-DNM_WITH_SPICE=ON")
> +    ++ (lib.optional withNetworkMap "-DNM_WITH_NETWORK_MAP=ON")
> +    ++ (lib.optional withDbus "-DNM_WITH_DBUS=ON")
> +    ;

```suggestion
    ++ lib.optional ovfSupport "-DNM_WITH_OVF_SUPPORT=ON"
    ++ lib.optional saveVMSupport "-DNM_SAVEVM_SNAPSHOTS=ON"
    ++ lib.optional withVNCClientSupport "-DNM_WITH_VNC_CLIENT=ON"
    ++ lib.optional withSpice "-DNM_WITH_SPICE=ON"
    ++ lib.optional withNetworkMap "-DNM_WITH_NETWORK_MAP=ON"
    ++ lib.optional withDbus "-DNM_WITH_DBUS=ON";
```
