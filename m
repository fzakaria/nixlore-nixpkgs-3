From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (rustc, cargo): (1.17.0, 0.18.0) -> (1.19.0, 0.20.0)
Date: Thu, 28 Sep 2017 18:25:55 +0000
Message-ID: <28459.c332923194@nixpkgs.nixlore.dev>
In-Reply-To: <28459@nixpkgs.nixlore.dev>
References: <28459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28459#issuecomment-332923194
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mguentner part of my `nixpkgs.overlays` may be interesting for you:

```nix
  nixpkgs.overlays = [
    (import /path/to/nixpkgs-mozilla)
    (self: super: {
      pijul = super.callPackage "${nix_store}/pijul.nix" { 
        rustPlatform = super.recurseIntoAttrs (super.makeRustPlatform {
          rustc = self.latest.rustChannels.stable.rust;
          inherit cargo;
        });
      };
      
      rustfmt-nightly = super.callPackage "${nix_store}/rustfmt-nightly.nix" { 
        rustPlatform = super.recurseIntoAttrs (super.makeRustPlatform {
          rustc = (self.rustChannelOf { date = "2017-09-20"; channel = "nightly"; }).rust;
          inherit cargo;
        });
      };
    })
  ];
```
