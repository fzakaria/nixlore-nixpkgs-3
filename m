From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage can fail when other nix builds are in progress
Date: Fri, 20 Dec 2019 08:11:03 +0000
Message-ID: <75888.c567833985@nixpkgs.nixlore.dev>
In-Reply-To: <75888@nixpkgs.nixlore.dev>
References: <75888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75888#issuecomment-567833985
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should read `/nix/store` during the build of a derivation since this directory is not immutable. So, i would prefer a solution that doesn't rely on the `/nix/store` directory.
The https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/store-path-to-layer.sh#L12 tar command is only used to create a `/nix/` and a `/nix/store` directory in the tar archive. I think it would be possible to create these directories in the build directory, and tar them by transforming the path to move them to `/` in the tar file.
I would suggest something such as:
```
$ mkdir -p nix/store 
$ tar  --transform='s,nix,/nix,' -cf  test.tar nix
$ tar -tf test.tar 
tar: Removing leading `/' from member names
/nix/
/nix/store/
``` 
Would this fix your issue?
