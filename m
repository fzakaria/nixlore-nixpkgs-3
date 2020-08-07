From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fonts.fontconfig.defaultFonts.emoji` does not work for some fonts
Date: Fri, 07 Aug 2020 00:16:30 +0000
Message-ID: <86713.c670252955@nixpkgs.nixlore.dev>
In-Reply-To: <86713@nixpkgs.nixlore.dev>
References: <86713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86713#issuecomment-670252955
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing that your test was `fc-match -s emoji`  and we've actually tested that continuously since the option was added in https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/fontconfig-default-fonts.nix#L31.  We even install two emoji fonts to be sure https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/fontconfig-default-fonts.nix#L13. Could you try with these fonts
```
fonts.fonts = with pkgs; [
      noto-fonts-emoji
      twitter-color-emoji
 ];
```

and

```
fonts.fontconfig.defaultFonts = {
   emoji = [ "Twitter Color Emoji" ];
 };
```

testing with `fc-match emoji | grep '\"Twitter Color Emoji\"'`?
