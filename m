From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: add `theme` option
Date: Sun, 11 Mar 2018 10:01:21 +0000
Message-ID: <36785.c372103234@nixpkgs.nixlore.dev>
In-Reply-To: <36785@nixpkgs.nixlore.dev>
References: <36785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36785#issuecomment-372103234
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want an opinion from maintainers about desirability of having the wrapper code inside the main package definition, if I were sure I would speak with more confidence.

The goal is to write
```
rofi.override {
  theme = writeTextFile "rofi.theme" ''
    …
  '';
}
```
instead of
```
  writeScriptBin "rofi" ''${rofi}/bin/rofi --theme "${writeTextFile ''
    …
  ''}" "$@"''
```
right?
