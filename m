From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.rygel: fix build
Date: Thu, 18 Apr 2019 11:57:53 +0000
Message-ID: <59824.c484474195@nixpkgs.nixlore.dev>
In-Reply-To: <59824@nixpkgs.nixlore.dev>
References: <59824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59824#issuecomment-484474195
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will take a look on complete fix later. This should be good to go for now.

I've runtime tested and it does load `/etc/rygel.conf`.

> Here is my failed build output: https://hastebin.com/inomojigis.sql

The command you used to build was incorrect
```
nix-build '<nixpkgs>' -A gnome3.rygel ~/repos/nixpkgs
```
should be
```
nix-build ~/repos/nixpkgs -A gnome3.rygel
```
By doing `<nixpkgs>` you just built this from nixpkgs of your current system.
