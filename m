From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.prepend fails to find file
Date: Tue, 16 Nov 2021 15:15:16 +0000
Message-ID: <70810.c970372183@nixpkgs.nixlore.dev>
In-Reply-To: <70810@nixpkgs.nixlore.dev>
References: <70810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70810#issuecomment-970372183
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that I've got it.
I'm doing something like this now, and it works!
```nix
{pkgs, ...}:
{
  nixpkgs = {
    overlays = [
      my_patch = {
        initrd = /path/to/patched_initrd;
      };
    ];
  };
  boot.initrd.prepend = ["${pkgs.my_patch.initrd}"];
  # other things...
}
```
