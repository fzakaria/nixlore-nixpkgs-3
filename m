From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: use skopeo to pull the image
Date: Sun, 17 Sep 2017 00:34:46 +0000
Message-ID: <29302.rc139298479@nixpkgs.nixlore.dev>
In-Reply-To: <29302.rc138626374@nixpkgs.nixlore.dev>
References: <29302@nixpkgs.nixlore.dev> <29302.rc138626374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29302#discussion_r139298479
X-GitHub-Login: grahamc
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

Can we come to a decision and get this merged and backported? My $0.02 is I think it is important to be able to pull by digest. This tooling has been largely broken forever. I'm not convinced too many people are depending on it.
