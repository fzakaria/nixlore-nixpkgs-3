From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixed derivation build error for jre on aarch64
Date: Sat, 08 Jun 2019 19:00:04 +0000
Message-ID: <62148.c500151646@nixpkgs.nixlore.dev>
In-Reply-To: <62148@nixpkgs.nixlore.dev>
References: <62148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62148#issuecomment-500151646
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the following code (unstable being https://nixos.org/channels/nixos-unstable):
```nix
let
unstable = import <unstable> {};
in
 nixpkgs.overlays = [
    (self: super: {
      kodi = unstable.pkgs.kodi;
    })
  ];
```
and the build succeeded. Thank you for your help !

However the video driver is now missing... Do any of you have previous experience with running xserver on `odroid-c2` by any chance ?
