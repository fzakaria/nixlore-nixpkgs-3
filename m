From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: use skopeo to pull the image
Date: Wed, 13 Sep 2017 13:55:19 +0000
Message-ID: <29302.rc138626374@nixpkgs.nixlore.dev>
In-Reply-To: <29302.patch.5570e0bd2af6@nixpkgs.nixlore.dev>
References: <29302@nixpkgs.nixlore.dev> <29302.patch.5570e0bd2af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29302#discussion_r138626374
X-GitHub-Login: copumpkin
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

Does "latest" really make sense as a tag to use here? I know you're just carrying it over from the previous version, but it seems like a recipe for distributing unreproducible code: I use `imageTag = "latest";`, set the sha256 I get, and then as long as it stays in my store, I don't think about it for a while. I push up the code to my colleagues who don't share my store, and they pull `latest` and get a different image. If anything I'd try to actively discourage folks from using `latest`. That might be a topic for a separate review though 😄
