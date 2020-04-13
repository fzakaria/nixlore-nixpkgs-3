From: "evax" <evax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bumblebee fails to keep GPU awake
Date: Mon, 13 Apr 2020 09:10:13 +0000
Message-ID: <76932.c612820550@nixpkgs.nixlore.dev>
In-Reply-To: <76932@nixpkgs.nixlore.dev>
References: <76932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76932#issuecomment-612820550
X-GitHub-Login: evax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having the same issue, thanks for investigating this @nomelif!

Using [extraNvidiaDeviceOptions](https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/tools/X11/bumblebee/default.nix#L30) the overlay can be simplified to:
```
  nixpkgs.overlays = [
    (self: super: {
      bumblebee = super.bumblebee.override {
        extraNvidiaDeviceOptions = ''
          Option "HardDPMS" "false"
        '';
      };
    })
  ];
```
