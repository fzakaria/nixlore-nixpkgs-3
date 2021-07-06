From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luks encryption manual on homepage not correct
Date: Tue, 06 Jul 2021 08:07:20 +0000
Message-ID: <87153.c874552291@nixpkgs.nixlore.dev>
In-Reply-To: <87153@nixpkgs.nixlore.dev>
References: <87153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87153#issuecomment-874552291
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this problem too, on unstable, rasperrypi4

I tried with:
```
            device="/dev/disk/by-uuid/<MY_UUID>";
```
```
            device="/dev/disk/by-label/CRYPT0";
```
turns out that for me it only works with:
```
            device="UUID=<MY_UUID>";
```
I got that format from here: https://github.com/NixOS/nixpkgs/blob/8eece9104370f5397b8d2e2a15129b77146589bb/nixos/modules/system/boot/luksroot.nix#L20-L21
But I don't understand why it was not working for me. Maybe the doc could be updated to include different supported formats though
