From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage fails while building bulk-layers.drv
Date: Sun, 15 Sep 2019 18:52:14 +0000
Message-ID: <68672.c531589927@nixpkgs.nixlore.dev>
In-Reply-To: <68672@nixpkgs.nixlore.dev>
References: <68672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68672#issuecomment-531589927
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this issue with the current nixpkgs:
```
% cat default.nix
{ dockerTools, hello }:

dockerTools.buildLayeredImage {
  name = "hello";
  contents = [ hello ];
}
% nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'
[...]
Finished building layer 'hello-granular-docker-layers'
building '/nix/store/la0nnj2f3qh9687hkk0012vn2k6zvh5k-docker-image-hello.tar.gz.drv'...
Cooking the image...
Finished.
/nix/store/2z47145w71ihvricdj3ka7x2h4qsighw-docker-image-hello.tar.gz
```
What does your full `test.nix` look like?
