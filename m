From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: fix export
Date: Wed, 14 Apr 2021 00:16:43 +0000
Message-ID: <80068.rc612854202@nixpkgs.nixlore.dev>
In-Reply-To: <80068.rc612568817@nixpkgs.nixlore.dev>
References: <80068@nixpkgs.nixlore.dev> <80068.rc612568817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068#discussion_r612854202
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -256,9 +256,13 @@ rec {
>        '');
>      in
>      runCommand name {} ''
> -      mkdir -p $out
>        cd ${result}
> -      cp layer.tar json VERSION $out
> +      if [ -e json && -e VERSION ] ; then

Hmm, not sure how that ever worked. I've patched it, and rebased against current head since it was quite out of date. Here's the test script I used:
```
with import <nixpkgs> { };

with dockerTools;

let
  img = pullImage {
    imageName = "hello-world";
    imageDigest =
      "sha256:1b26826f602946860c279fce658f31050cff2c596583af237d971f4629b57792";
    sha256 = "sha256-OBFb2u3K0UbEs2R7oy35Vxc4JnLcn6QgMZBHk6bWDLQ=";
    finalImageName = "hello-world";
    finalImageTag = "latest";
  };
  tar = exportImage {
    fromImage = img;
    diskSize = 30000;
  };
in tar
```
