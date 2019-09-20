From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc fails to start due to some Qt error on `unstable`
Date: Fri, 20 Sep 2019 03:57:27 +0000
Message-ID: <68853.c533394944@nixpkgs.nixlore.dev>
In-Reply-To: <68853@nixpkgs.nixlore.dev>
References: <68853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68853#issuecomment-533394944
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @l0b0, I'd be happy to help you.

Putting this in your `configuration.nix` should work
```nix
nixpkgs.overlays =  [
  (self: super: {
    keepassxc = super.keepassxc.overrideAttrs(old: {
      preFixup = ''
        wrapQtApp $out/bin/keepassxc
      '';
    });
  })
];
```
