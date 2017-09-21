From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.buildImage` fails
Date: Thu, 21 Sep 2017 11:46:49 +0000
Message-ID: <29636.c331132839@nixpkgs.nixlore.dev>
In-Reply-To: <29636@nixpkgs.nixlore.dev>
References: <29636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29636#issuecomment-331132839
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Stange, it works for me:
```
nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/a75265924f5f3ee73fdd30c9713b2f8177b7fb98.tar.gz -E 'with import <nixpkgs> {}; pkgs.dockerTools.pullImage { imageName = "alpine"; imageTag = "3.6"; sha256 = "120lvxx285f0xmrsq4v3p2ny6ln32nm35n78rz21p3ybqr454grg"; }' --check
checking path(s) ‘/nix/store/7jd2j7jp607rmdmx9rviqc9gx8fs5abk-docker-image-alpine-3.6.tar’
Getting image source signatures
Copying blob sha256:88286f41530e93dffd4b964e1db22ce4939fffa4a4c665dab8591fbab03d4926
 975.12 KB / 1.90 MB 
Copying config sha256:76da55c8019d7a47c347c0dceb7a6591144d232a7dd616242a367b8bed18ecbc
 0 B / 1.48 KB  MB 
Writing manifest to image destination
Storing signatures
warning: rewriting hashes in ‘/nix/store/7jd2j7jp607rmdmx9rviqc9gx8fs5abk-docker-image-alpine-3.6.tar’; cross fingers
/nix/store/7jd2j7jp607rmdmx9rviqc9gx8fs5abk-docker-image-alpine-3.6.tar
```
