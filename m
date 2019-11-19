From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start FreeCAD on Debian
Date: Tue, 19 Nov 2019 20:26:29 +0000
Message-ID: <73725.c555697164@nixpkgs.nixlore.dev>
In-Reply-To: <73725@nixpkgs.nixlore.dev>
References: <73725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73725#issuecomment-555697164
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More or less as expected, you have a newer and more advanced system `fonts.conf` than our Fontconfig packages knows how to handle.

You could try setting `$FONTCONFIG_FILE` to point to the output of building something like 
```
makeFontsConf {
      fontDirectories = [
        carlito dejavu_fonts
        freefont_ttf xorg.fontmiscmisc
        liberation_ttf_v1liberation_ttf_v2
      ];
    }
```
