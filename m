From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.buildImage` fails
Date: Thu, 21 Sep 2017 11:32:48 +0000
Message-ID: <29636.c331130146@nixpkgs.nixlore.dev>
In-Reply-To: <29636@nixpkgs.nixlore.dev>
References: <29636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29636#issuecomment-331130146
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run the test, I don't even get  to the buildImage step:
```
nix-build  \ 
 -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/a75265924f5f3ee73fdd30c9713b2f8177b7fb98.tar.gz \
-E 'with import <nixpkgs> {}; pkgs.dockerTools.pullImage { imageName = "alpine"; imageTag = "3.6"; sha256 = "120lvxx285f0xmrsq4v3p2ny6ln32nm35n78rz21p3ybqr454grg"; }'                                 

these derivations will be built:
  /nix/store/9zsp8qyx904qr8p4ishap3sml7yhi09s-docker-image-alpine-3.6.tar.drv
building path(s) ‘/nix/store/7jd2j7jp607rmdmx9rviqc9gx8fs5abk-docker-image-alpine-3.6.tar’
time="2017-09-21T11:32:00Z" level=fatal msg="Error initializing image from source docker://alpine:3.6: pinging docker registry returned: Get https://registry-1.docker.io/v2/: x509: failed to load system roots and no roots provided" 
builder for ‘/nix/store/9zsp8qyx904qr8p4ishap3sml7yhi09s-docker-image-alpine-3.6.tar.drv’ failed with exit code 1
error: build of ‘/nix/store/9zsp8qyx904qr8p4ishap3sml7yhi09s-docker-image-alpine-3.6.tar.drv’ failed
```
