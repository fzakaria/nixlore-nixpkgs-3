From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skopeo: 0.2.0 -> 1.0.0, don't set policy and tmpdir during build
Date: Fri, 15 May 2020 09:12:09 +0000
Message-ID: <87821.rc425670632@nixpkgs.nixlore.dev>
In-Reply-To: <87821.patch.42232493a378@nixpkgs.nixlore.dev>
References: <87821@nixpkgs.nixlore.dev> <87821.patch.42232493a378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87821#discussion_r425670632
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -95,7 +95,7 @@ rec {
>        sourceURL = "docker://${imageName}@${imageDigest}";
>        destNameTag = "${finalImageName}:${finalImageTag}";
>      } ''
> -      skopeo --override-os ${os} --override-arch ${arch} copy "$sourceURL" "docker-archive://$out:$destNameTag"
> +      skopeo --insecure-policy --tmpdir=/tmp --override-os ${os} --override-arch ${arch} copy "$sourceURL" "docker-archive://$out:$destNameTag"

How about ?

```suggestion
      skopeo --insecure-policy --tmpdir=$TMPDIR --override-os ${os} --override-arch ${arch} copy "$sourceURL" "docker-archive://$out:$destNameTag"
```
