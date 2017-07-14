From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker tools layering with pullImage is broken
Date: Fri, 14 Jul 2017 12:38:10 +0000
Message-ID: <27294.c315349308@nixpkgs.nixlore.dev>
In-Reply-To: <27294@nixpkgs.nixlore.dev>
References: <27294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27294#issuecomment-315349308
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not the problem in pullImage, because it uses docker command to pull image and will always be compatible with current docker, the problem is in the logic of buildImage, it does include logic of extracting tars and other low level stuff, maybe it was some day compatible with docker logic but I am sure it is not anymore because docker is in active development, it is bound to change even more in the near future.

Possible solution (it is not ideal, as pullImage is not) is that we use docker directly like in pullImage and use Dockerfile to generate combined image:

1. load base image to docker
2. Dockerfile .. something in the lines of this
```
FROM ${baseImage.name}
ADD  ${contents[0]}  /
ADD  ${contents[1]}  /
.
.
.
```
3. run it and export the image to nix store

it is far from ideal, but I think this is the only way unless we have someone that wants to actively develop dockerTools
