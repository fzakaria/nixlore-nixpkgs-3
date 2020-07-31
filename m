From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambootracker: init at 0.4.3
Date: Fri, 31 Jul 2020 18:45:11 +0000
Message-ID: <81840.rc463773066@nixpkgs.nixlore.dev>
In-Reply-To: <81840.patch.0e9f38426a24@nixpkgs.nixlore.dev>
References: <81840@nixpkgs.nixlore.dev> <81840.patch.0e9f38426a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81840#discussion_r463773066
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bambootracker/default.nix b/pkgs/applications/audio/bambootracker/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +      install -Dm644 res/icon/icon_$size.png $out/share/icons/hicolor/$size/apps/BambooTracker.png
> +    done
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A tracker for YM2608 (OPNA) which was used in NEC PC-8801/9801 series computers.";
> +    homepage = "https://github.com/rerrahkr/BambooTracker";
> +    license = licenses.gpl2;

Should be

```suggestion
    license = licenses.gpl2Only;
```

if this is GPL2 only or `gpl2Later` if it's GPL2 or any later version of the GPL.
