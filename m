From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run can't run pennywise
Date: Fri, 13 Sep 2019 01:58:04 +0000
Message-ID: <68267.c531070483@nixpkgs.nixlore.dev>
In-Reply-To: <68267@nixpkgs.nixlore.dev>
References: <68267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68267#issuecomment-531070483
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could paste the code below somewhere in `configuration.nix` and run `nixos-rebuild switch`.

```nix
  nixpkgs.overlays = [ 
    (self: super: {
      appimage-run = super.appimage-run.override {
        extraPkgs = p: with p; [
          at-spi2-core
        ];
      };
    })
  ];
```
