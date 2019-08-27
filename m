From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: 3.9.2895 -> 3.10.2904, mac 3.9.2943 -> 3.10.3133
Date: Tue, 27 Aug 2019 18:33:30 +0000
Message-ID: <67557.c525428433@nixpkgs.nixlore.dev>
In-Reply-To: <67557@nixpkgs.nixlore.dev>
References: <67557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67557#issuecomment-525428433
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toonn  The most simple way to do this is like

```
 nix eval -f .  wire-desktop.src.urls --argstr "system" "x86_64-darwin"
[ "https://github.com/wireapp/wire-desktop/releases/download/macos%2F3.10.3133/Wire.pkg" ]

 nix eval -f .  wire-desktop.src.urls --argstr "system" "x86_64-linux"
[ "https://wire-app.wire.com/linux/debian/pool/main/Wire-3.10.2904_amd64.deb" ]
```
(be sure to change the versions in the expression.)

and use `nix-prefetch-url` on the urls for the hashes.
