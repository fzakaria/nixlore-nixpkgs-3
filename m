From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: use skopeo to pull the image
Date: Wed, 13 Sep 2017 23:11:50 +0000
Message-ID: <29302.rc138762912@nixpkgs.nixlore.dev>
In-Reply-To: <29302.rc138626374@nixpkgs.nixlore.dev>
References: <29302@nixpkgs.nixlore.dev> <29302.rc138626374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29302#discussion_r138762912
X-GitHub-Login: purefn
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

Being able to pull by the image digest, previously called `imageId` in `dockerTools`, is what my team has been using. The change earlier this year repurposed `imageId` to what it is now, which is not nearly as useful and has prevented us from updating `nixpkgs` on our projects. I am in favor of changing `imageId` back to what it meant before the change use a VM.
