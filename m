From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installed fonts are not visible to xfontsel
Date: Tue, 03 May 2016 13:46:16 +0000
Message-ID: <15189.c216532046@nixpkgs.nixlore.dev>
In-Reply-To: <15189@nixpkgs.nixlore.dev>
References: <15189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15189#issuecomment-216532046
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @edolstra I'm using stumpwm, which apparently needs server-side fonts.

You can install truetype support contrib module, though.

You would need an override like that:

```
 stumpwm = pkgs.lib.overrideDerivation pkgs.stumpwm (x: {
   nativeBuildInputs = x.nativeBuildInputs ++ [
     pkgs.stumpwm.lispPackages.clx-truetype
     pkgs.stumpwm.lispPackages.clx-xkeyboard
   ];
   installPhase = (x.installPhase or "") + ''
     echo "$nativeBuildInputs" > "$out/nix-support/build-inputs"
   '';
 });
```

and load the `ttf-fonts` module.
