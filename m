From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayward: init at 26.12.2
Date: Thu, 31 Dec 2026 15:17:57 +0000
Message-ID: <608924.rc5110327091@nixpkgs.nixlore.dev>
In-Reply-To: <608924.patch.9be475bd84ff@nixpkgs.nixlore.dev>
References: <608924@nixpkgs.nixlore.dev> <608924.patch.9be475bd84ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608924#discussion_r5110327091
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231151757.Xlvoxj38qNqFZ3vpDju5kTGSTf1GTd44Rb8r2Rg2vuo@z>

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

```suggestion
++ [ (if withSystemd then systemdLibs else eudev) ];
```
