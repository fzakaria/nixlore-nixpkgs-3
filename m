From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage can fail when other nix builds are in progress
Date: Mon, 23 Dec 2019 19:57:31 +0000
Message-ID: <75888.c568567645@nixpkgs.nixlore.dev>
In-Reply-To: <75888@nixpkgs.nixlore.dev>
References: <75888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75888#issuecomment-568567645
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing the PR quite a bit and it does fix the issue with the script very nicely.

However, it does't completely fix the problem with building layered images in parallel because  building the final tarball at https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/default.nix#L628 can fail in a similar way.

```
docker-image-learning-server-nix.tar.gz> Cooking the image...
docker-image-learning-server-nix.tar.gz>  tar: ./6773e5a7a063b5386300f1675b617904d21ee4b8c7f9d75b275c67a62cf18e0a/layer.tar: file changed as we read it
```

I'm absolutely baffled by what `tar` might be seeing. Those files are built as part of a prior derivation so they should not be changed at all. I've compared the file attributes and checksum of the `layer.tar` files from before and after that `tar` command is run and confirmed that nothing actually changes with the file(s) in question. I have no idea why building multiple layered images would even cause this issue, as those derivations aren't sharing the granular layers derivation in any way.

At this point I have to move on and will just be reverting to building our layered images separately from the derivations that compose them and using `--max-jobs 1` when building the layered docker images. :cry:
