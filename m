From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: use skopeo to pull the image
Date: Thu, 14 Sep 2017 16:37:17 +0000
Message-ID: <29302.rc138946845@nixpkgs.nixlore.dev>
In-Reply-To: <29302.rc138626374@nixpkgs.nixlore.dev>
References: <29302@nixpkgs.nixlore.dev> <29302.rc138626374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29302#discussion_r138946845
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

@copumpkin Sadly, no. I had run into another issue with that commit, #27294, and thought when that had been fixed it fixed our only issue. I tried it and encountered more problems, but didn't  get to in any further until just recently.
