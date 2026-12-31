From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayward: init at 26.12.2
Date: Thu, 31 Dec 2026 15:18:48 +0000
Message-ID: <608924.rc5110333862@nixpkgs.nixlore.dev>
In-Reply-To: <608924.rc5110327091@nixpkgs.nixlore.dev>
References: <608924@nixpkgs.nixlore.dev> <608924.rc5110327091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608924#discussion_r5110333862
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swayward/package.nix b/pkgs/by-name/sw/swayward/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +    python3
> +    seatd
> +    wayland
> +  ]
> +  ++ lib.optional (withDbus || withScreencastSupport || withSystemd) dbus
> +  ++ lib.optional withScreencastSupport pipewire
> +  ++ lib.optional withSystemd systemdLibs
> +  ++ lib.optional (!withSystemd) eudev;

the second `lib.optional` is a littlebit to much boilerplate in this case
