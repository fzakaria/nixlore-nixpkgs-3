From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Implement RFC0035 II: Electric Boogaloo
Date: Mon, 05 Nov 2018 17:44:21 +0000
Message-ID: <49769.rc230845953@nixpkgs.nixlore.dev>
In-Reply-To: <49769.patch.9ec40cc3bfd5@nixpkgs.nixlore.dev>
References: <49769@nixpkgs.nixlore.dev> <49769.patch.9ec40cc3bfd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49769#discussion_r230845953
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -28,7 +29,8 @@ rec {
>      });
>  
>      docker-containerd = (containerd.override { inherit go; }).overrideAttrs (oldAttrs: rec {
> -      name = "docker-containerd";
> +      name = "docker-containerd-${version}";

does this mean that the abstraction breaks down on override?
```suggestion
      pname = "docker-containerd";
```
