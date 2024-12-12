From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refresh the font cache after a `nixos-rebuild switch`
Date: Thu, 12 Dec 2024 10:43:28 +0000
Message-ID: <57780.c2538520996@nixpkgs.nixlore.dev>
In-Reply-To: <57780@nixpkgs.nixlore.dev>
References: <57780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57780#issuecomment-2538520996
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, and `fc-cache -rf` doesn't work, but `rm -rf ~/.cache/fontconfig/` fixed it.

```
❯ kitty
fast_data_types.FreeTypeError: Failed to load face from path: /home/xyenon/.nix-profile/share/fonts/truetype/NerdFonts/CaskaydiaCoveNerdFontMono-SemiBold.ttf with error: cannot open resource
[0.081] Failed to convert descriptor to face for bold font
```
