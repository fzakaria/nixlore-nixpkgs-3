From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Fri, 20 Nov 2015 16:17:21 +0000
Message-ID: <11156.c158447787@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-158447787
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There we go, cleaned up of all the docker impure evilness. It's all pure nix without virtual machines, and without docker. We generate compatible docker images.

``` nix
with import ./. {};

rec {
  image1 = dockerTools.mkImage { drv = bash; };
  layeredImage1 = dockerTools.toLayeredImage { name = "bash"; image = image1; };
  image2 = dockerTools.mkImage { drv = python; };
  image3 = dockerTools.mkImage { drv = perl; };
  bash-python = dockerTools.mergeImages { name = "bash-python"; baseImage = layeredImage1; image = image2; };
  bash-python-perl = dockerTools.mergeImages { name = "bash-python-perl"; baseImage = bash-python; image = image3; };
}
```

```
# docker load -i result
# docker history bash-python-perl
IMAGE               CREATED               CREATED BY          SIZE
6fc05ae2aee1        45.917024 years ago                       145.2 MB
0494c69c169b        45.917024 years ago                       68.29 MB
d2ac909653e5        45.917024 years ago                       40.8 MB
# docker run -t -i bash-python-perl /nix/store/rfcsnszaw2jlkqdgg65h3phss8xa0mlp-python-2.7.10/bin/python
Python 2.7.10 (default, Jan 01 1970, 00:00:01) 
[GCC 4.9.3] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> 
```

Not only, we can also add all the various `CMD` and `ENTRYPOINT` ecc. as the spec is very simple. The `ADD` command can be simply replaced by a series of extra shell commands. At this point we have replaced `docker build` with our pure nix variant.

That `mergeImages` should really become `dockerBuild`.

Just one nitpick :D @edolstra why was I able to use `/dev/urandom` in a chrooted build? Shouldn't that dev be faked?
