From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fonts.fontconfig.defaultFonts.emoji` does not work for some fonts
Date: Fri, 07 Aug 2020 13:22:52 +0000
Message-ID: <86713.c670514167@nixpkgs.nixlore.dev>
In-Reply-To: <86713@nixpkgs.nixlore.dev>
References: <86713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86713#issuecomment-670514167
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your test works. However

```
fonts.fonts = with pkgs; [
  noto-fonts-emoji
];
fonts.fontconfig.defaultFonts = {
  emoji = [ "Noto Emoji" ];
};
```

with `fc-match emoji | grep '\"Noto Emoji\"'` and

```
fonts.fonts = with pkgs; [
  dejavu_fonts
  noto-fonts-emoji
];
fonts.fontconfig.defaultFonts = {
  emoji = [ "DejaVu Sans Mono" ];
};
```

with `fc-match emoji | grep '\"DejaVu Sans Mono\"'`

does not work. In both cases, the top emoji font is `"Noto Color Emoji"` instead of the configured default emoji.
