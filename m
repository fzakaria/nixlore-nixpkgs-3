From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emoji Fonts Crash st
Date: Sun, 22 Sep 2019 16:58:30 +0000
Message-ID: <69073.c533898603@nixpkgs.nixlore.dev>
In-Reply-To: <69073@nixpkgs.nixlore.dev>
References: <69073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69073#issuecomment-533898603
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that installing fallback emoji font that contains black-and-white glyphs will fix the crash, while color emoji still being used in applications that support them.

```
{
  fonts = {
    fonts = with pkgs; [
      twemoji-color-font
    ];
  };
  fonts.enableDefaultFonts = true;
}
```
