From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Fri, 20 Nov 2015 12:33:01 +0000
Message-ID: <11156.c158385958@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-158385958
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright. For now I've workarounded that issue, and we can only deal with layered images that have a name, because we cannot know easily the image id of the loaded image.

So we can stack as many layers as we want from independent images:
``` nix
with import <nixpkgs> {};

rec {
  image1 = dockerTools.createImage { drv = bash; };
  image2 = dockerTools.createImage { drv = python; };
  image3 = dockerTools.createImage { drv = perl; };
  bash-python = dockerTools.mergeImages { name = "bash-python"; baseImage = image1; image = image2; };
  bash-python-perl = dockerTools.mergeImages { name = "bash-python-perl"; baseImage = bash-python; image = image3; };
}
```
Do `nix-build -A bash-python-perl; docker load -i result` et voila!

Going to add also some other useful tools, like converting a flattened image to an image with one layer, and viceversa.
