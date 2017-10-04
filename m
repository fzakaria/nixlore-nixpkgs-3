From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incredibly ugly font rendering in NixOS when anti-aliasing is disabled
Date: Wed, 04 Oct 2017 14:51:47 +0000
Message-ID: <30085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30085
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I *really* dislike anti-aliased fonts, because they always look very blurry to me.

On Debian I had disabled anti-aliasing, and with a lot of tweaking I managed to get my fonts to look *really* good. They were crisp, clear, and without any deformities, even though anti-aliasing was disabled.

On NixOS however, when I disable anti-aliasing it makes the fonts look ***incredibly*** awful.

This problem happens with every font, including fonts like `Arial`, `Verdana`, `Noto Sans`, `DejaVu Sans`, `Source Sans Pro`, `Liberation Sans`, `Liberation Mono`, etc.

It doesn't matter if the font is a free font, a Microsoft font, or a monospace font, they **all** look awful:

https://i.imgur.com/BgXteG3.png

https://i.imgur.com/7TTNu20.png

P.S. The font that is displayed when booting NixOS (before X has started) looks **really** good: crisp, clean, awesome, just like how it should be. It's only after X is started that the fonts look bad.

P.S. The computer which has Debian on it is different from the computer which has NixOS on it, *but* I'm using the same computer monitor for both, so I don't think it's a hardware issue.

### Steps to reproduce

To reproduce it, you only need to set `fonts.fontconfig.antialias` to `false` in `configuration.nix`:

```nix
{
  fonts = {
    fontconfig = {
      antialias = false;
    };
  };
}
```

I've tried changing almost every single `fonts` setting, but nothing helped.

I've also tried creating a `~/.config/fontconfig/fonts.conf` file and changing many things in there, but it also didn't help.

I also tried copying the `fonts.conf` file from Debian over to `~/.config/fontconfig/fonts.conf`, but that also didn't help.

## Technical details

* System: NixOS 18.03pre117013.aebdc892d6 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03pre117013.aebdc892d6
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30085
