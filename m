From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig: font names fonts instead of strings
Date: Mon, 01 Jun 2015 17:38:55 +0000
Message-ID: <8114.c107650486@nixpkgs.nixlore.dev>
In-Reply-To: <8114@nixpkgs.nixlore.dev>
References: <8114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8114#issuecomment-107650486
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Font derivations could have checked attribute hierarchies, perhaps? Something like:

``` nix
mkFontDerivation {
  name = "foo-1.2";
  fonts = {
    baskerville = [ "light" "bold" "boldlikewhoa" ];
    garamond-premier-pro = [ "poor" ];
  };
}
```

And the derivation builder would:
1. Ensure that those fonts are actually in the output
2. Ensure that they're valid
3. Create attributes on the output that match the implied hierarchy

Might be overcomplicating things, but doesn't seem too hard at first glance.
