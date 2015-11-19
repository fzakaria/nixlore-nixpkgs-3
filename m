From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Thu, 19 Nov 2015 21:30:52 +0000
Message-ID: <11156.c158203809@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-158203809
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datakurre with a delta it could be possible yes, but it's still another step to do from the outside :( But yeah, it's indeed a step not involving an http server :D

So I think all this will be divided into two things:
- A merge script which does the delta and then docker build. Much like this PR does, but without the http server, as suggested by @datakurre . So this already lets you create the layered image but in your docker system environment.
- Additionally, we can create pure layered docker images with `runInLinuxVM` by using the above script.

This leads to a series of image manipulation tools:
- `create: drv -> image.tar.gz` . It's the simple base image, and it's pure.
- `nix-docker-merge`, installable script which creates a layered image on the system of two images, one of which is already in the system and the other is a tar.gz, and it's impure.
- `mergeImages: image1.tar.gz, image2.tar.gz -> merged.tar.gz`, pure layered image creation, more expensive and requires kvm, but it's portable to other systems for `docker load` and buildable by hydra.

The above ones should be the very basic functionalities on top of which one creates other utility functions.
