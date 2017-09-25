From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.buildImage` fails
Date: Mon, 25 Sep 2017 12:46:56 +0000
Message-ID: <29636.c331869866@nixpkgs.nixlore.dev>
In-Reply-To: <29636@nixpkgs.nixlore.dev>
References: <29636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29636#issuecomment-331869866
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, the supplied patch does not fix the problem for me.
```
nix-build  -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/35f205a4b624bceca7c53b9c19ddac5f37a5ae4c.tar.gz -E 'with import <nixpkgs> {}; pkgs.dockerTools.buildImage { fromImage = pkgs.dockerTools.pullImage { imageName = "alpine"; imageTag = "3.6"; sha256 = "120lvxx285f0xmrsq4v3p2ny6ln32nm35n78rz21p3ybqr454grg";}; name = "test"; }'
```
gives me
```
building path(s) ‘/nix/store/7jd2j7jp607rmdmx9rviqc9gx8fs5abk-docker-image-alpine-3.6.tar’
time="2017-09-25T12:45:32Z" level=fatal msg="Error initializing image from source docker://alpine:3.6: pinging docker registry returned: Get https://registry-1.docker.io/v2/: x509: failed to load system roots and no roots provided" 
builder for ‘/nix/store/7z6ppk8asf6bl33miilsim9lbag8p0f8-docker-image-alpine-3.6.tar.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/wwrvdsmm8744gbcg8lznjqshinp9mi97-docker-image-test.tar.gz.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/wwrvdsmm8744gbcg8lznjqshinp9mi97-docker-image-test.tar.gz.drv’ failed
```
EDIT: I use sandboxing on NixOS system.
