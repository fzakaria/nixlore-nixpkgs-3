From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] plasma-hud: init at 19.10.1
Date: Sun, 15 Aug 2021 09:33:18 +0000
Message-ID: <74085.rc689060607@nixpkgs.nixlore.dev>
In-Reply-To: <74085.rc689009499@nixpkgs.nixlore.dev>
References: <74085@nixpkgs.nixlore.dev> <74085.rc689009499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74085#discussion_r689060607
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/plasma-hud/default.nix b/pkgs/misc/plasma-hud/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    gobject-introspection
> +  ];
> +  format = "other";
> +  patchPhase = ''
> +    sed -i "s:/usr/lib/plasma-hud:$out/bin:" etc/xdg/autostart/plasma-hud.desktop
> +  '';
> +  installPhase = ''
> +    patchShebangs

What do you mean?
