From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambootracker: init at 0.4.3
Date: Fri, 31 Jul 2020 18:42:20 +0000
Message-ID: <81840.rc463771854@nixpkgs.nixlore.dev>
In-Reply-To: <81840.patch.0e9f38426a24@nixpkgs.nixlore.dev>
References: <81840@nixpkgs.nixlore.dev> <81840.patch.0e9f38426a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81840#discussion_r463771854
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bambootracker/default.nix b/pkgs/applications/audio/bambootracker/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    for size in 16x16 256x256; do
> +      install -Dm644 res/icon/icon_$size.png $out/share/icons/hicolor/$size/apps/BambooTracker.png
> +    done
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A tracker for YM2608 (OPNA) which was used in NEC PC-8801/9801 series computers.";

```suggestion
    description = "A tracker for YM2608 (OPNA) which was used in NEC PC-8801/9801 series computers";
```

Description should not end in a dot (following the contribution guidelines).
