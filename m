From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refresh the font cache after a `nixos-rebuild switch`
Date: Sun, 10 Mar 2024 13:06:16 +0000
Message-ID: <57780.c1987223129@nixpkgs.nixlore.dev>
In-Reply-To: <57780@nixpkgs.nixlore.dev>
References: <57780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57780#issuecomment-1987223129
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've just run into this, symptoms being that kitty fails to launch with:

```
fast_data_types.FreeTypeError: Failed to load face from path: /home/ash/.nix-profile/share/fonts/truetype/iosevka-regular.ttf with error: cannot open resource
[070 12:56:59.491789] Failed to convert descriptor to face for medium font
```

`fc-list Iosevka` printed that path too, but the real path ended with `Iosevka-Regular.ttf`. I have no idea what caused the change. Rebooting didn't fix it.

`fc-cache -rf` fixed it and took less than three seconds, so would seem potentially worth doing in the activation script or similar... (maybe at least in home-manager if not directly in nixos-rebuild)
