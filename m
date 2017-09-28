From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: add 17.09.0-ce
Date: Thu, 28 Sep 2017 05:07:05 +0000
Message-ID: <29843.rc141527044@nixpkgs.nixlore.dev>
In-Reply-To: <29843.patch.825e417457d8@nixpkgs.nixlore.dev>
References: <29843@nixpkgs.nixlore.dev> <29843.patch.825e417457d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29843#discussion_r141527044
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -44,6 +44,13 @@ rec {
>          rev = containerdRev;
>          sha256 = containerdSha256;
>        };
> +
> +      # This should go into the containerd derivation once 1.0.0 is out
> +      preBuild = ''
> +        mkdir $(pwd)/vendor/src

This breaks `docker_17_06` which already has `vendor/src`: https://github.com/containerd/containerd/tree/6e23458c129b551d5c9871e5174f6b1b7f6d1170/vendor/src
