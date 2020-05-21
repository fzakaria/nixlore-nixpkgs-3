From: "mebubo" <mebubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-ext4-fs: use mkfs.ext4 instead of cptofs
Date: Thu, 21 May 2020 11:36:45 +0000
Message-ID: <82718.c632038028@nixpkgs.nixlore.dev>
In-Reply-To: <82718@nixpkgs.nixlore.dev>
References: <82718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82718#issuecomment-632038028
X-GitHub-Login: mebubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have successfully used this in conjunction with #86291 to cross-build an aarch64 image for a raspberry 3 via https://github.com/nix-community/nixos-generators (+ enabling `binfmt.emulatedSystems = [ "aarch64-linux" ];` on the host x86_64 system):

```
nixos-generate --format sd-aarch64 --system aarch64-linux -I nixpkgs=[path-to-nixpkgs] --configuration configuration.nix
```

Can confirm that this change gets rid of the `error while reading directory ... Cannot allocate memory` errors.
