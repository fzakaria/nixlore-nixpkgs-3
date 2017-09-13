From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: use skopeo to pull the image
Date: Wed, 13 Sep 2017 14:26:32 +0000
Message-ID: <29302.rc138635732@nixpkgs.nixlore.dev>
In-Reply-To: <29302.rc138626374@nixpkgs.nixlore.dev>
References: <29302@nixpkgs.nixlore.dev> <29302.rc138626374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29302#discussion_r138635732
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -30,7 +30,20 @@ rec {
> [...]
>  
> -  pullImage = callPackage ./pull.nix {};
> +  pullImage =
> +    let
> +      nameReplace = name: builtins.replaceStrings ["/" ":"] ["-" "-"] name;
> +    in
> +      # For simplicity we only support sha256.
> +      { imageName, imageTag ? "latest", imageId ? "${imageName}:${imageTag}"

I fully agree with you.
Since this PR will be backported into 17.09, maybe it would be better to minimize changes.

So I could open another PR to remove the default "latest" value and go further. 
It's possible to pull image by using the image digest (immutable):
https://docs.docker.com/engine/reference/commandline/pull/#pull-an-image-by-digest-immutable-identifier
Moreover, this is supported by Skopeo. So maybe we could add a `digest` argument and print a warning if the user uses the tag. I'm not sure that removing the tag argument is a good idea because it's not easy to find the digest of an image (I was not able to find it on the docker hub...).
