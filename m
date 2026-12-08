From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrb-338: init at 2026.1230.1552
Date: Tue, 08 Dec 2026 20:19:39 +0000
Message-ID: <593842.rc4847133497@nixpkgs.nixlore.dev>
In-Reply-To: <593842.rc4832936387@nixpkgs.nixlore.dev>
References: <593842@nixpkgs.nixlore.dev> <593842.rc4832936387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593842#discussion_r4847133497
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208201939.8w_RKSwgIrIgZeilpsARgrFOciwTw6Bz7ZKagIYoI7k@z>

> diff --git a/pkgs/by-name/op/openrb-338/package.nix b/pkgs/by-name/op/openrb-338/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +        libxkbcommon
> +        libGL
> +        wayland
> +        vulkan-loader
> +        dbus
> +      ]
> +    }" $out/bin/OpenRB-338
> +  '';

I think there must be somewhere in the build script that stripped rpath. If you find it, patch the build script instead of adding rpath in fixup.
