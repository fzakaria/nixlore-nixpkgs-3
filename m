From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Fri, 20 Nov 2015 01:02:12 +0000
Message-ID: <11156.c158247438@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-158247438
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright :D We have it...
``` nix
with import <nixpkgs> {};

let
  image1 = dockerTools.createImage { drv = bashInteractive; };
  image2 = dockerTools.createImage { drv = python; };
in
  dockerTools.mergeImages { name = "bash-python"; inherit image1 image2; }
```
```
$ nix-build
/nix/store/br5hqbzcqcgv7fy85pp7h91smpia32nb-bash-python.tar.gz
# docker load -i result
# docker history 240c630f46d8
IMAGE               CREATED             CREATED BY                                      SIZE                COMMENT
240c630f46d8        5 minutes ago       /bin/sh -c #(nop) ADD dir:f576a907f86b772f9b7   68.29 MB            
df1dafed18ab        6 minutes ago                                                       50.16 MB            Imported from -
```
There are three problems:
1. When doing `docker build` I've passed `-t bash-python`, but then `docker load` ignored the name and imported it anonymously.
2. But the real problem is that `docker load` does not print the image id :( hence `mergeImages` will not work with layered images................... that's really something to report to docker.
3. Still have to work more on disk size estimation, but the basics are there.
