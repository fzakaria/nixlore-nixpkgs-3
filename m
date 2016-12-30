From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail firefox desktop
Date: Fri, 30 Dec 2016 01:14:27 +0000
Message-ID: <21413.c269718367@nixpkgs.nixlore.dev>
In-Reply-To: <21413@nixpkgs.nixlore.dev>
References: <21413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21413#issuecomment-269718367
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is the best way but I would simply change the `desktopItem` by overriding the firefox derivation. Something like this should work
```
nixpkgs.config.packageOverrides = pkgs: with pkgs; {
  firefox = stdenv.lib.overrideDerivation firefox (_: {
    desktopItem = makeDesktopItem {...};
  });
};
```
