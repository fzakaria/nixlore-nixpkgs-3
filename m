From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/docker-containers.nix: enhance functionality
Date: Mon, 27 Jan 2020 09:22:04 +0000
Message-ID: <78366.rc371130708@nixpkgs.nixlore.dev>
In-Reply-To: <78366.patch.0fa422068a46@nixpkgs.nixlore.dev>
References: <78366@nixpkgs.nixlore.dev> <78366.patch.0fa422068a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78366#discussion_r371130708
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -153,6 +163,24 @@ let
>            example = "/var/lib/hello_world";
>          };
>  
> +        containerDependencies = mkOption {

I'm not sure  this option is a good idea since it is fragile: you are only checking the container is started but you are not sure the container application is ready. If you depend on a container, this is because you want to consume an application of this container and it would be better to be sure this application is ready. To achieve this, you would have to implement a probe to check your service is **really** responding.

Also, if a user really wants to do that, it is still possible for him to add such kind of dependencing by manipulating the associated systemd service directly.
