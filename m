From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon keyboard input (mostly) ignored
Date: Fri, 12 Jul 2019 07:49:20 +0000
Message-ID: <64641.c510786902@nixpkgs.nixlore.dev>
In-Reply-To: <64641@nixpkgs.nixlore.dev>
References: <64641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64641#issuecomment-510786902
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer if you could enable debugging for gala
```nix
nixpkgs.overlays = [
  (self: super: {
      pantheon = super.pantheon.overrideScope' (pself: psuper: {
        gala = self.enableDebugging (psuper.gala.overrideAttrs(old: rec { mesonBuildType = "debug"; }));
      });
    })
];
```

and then do `coredumpctl gdb` then `bt`. (send that output)
