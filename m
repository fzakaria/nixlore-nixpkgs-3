From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit interfaces: fix dependency tracking
Date: Tue, 11 Oct 2016 22:19:09 +0000
Message-ID: <19464.rc82901552@nixpkgs.nixlore.dev>
In-Reply-To: <19464.patch.f16f4daa5be7@nixpkgs.nixlore.dev>
References: <19464@nixpkgs.nixlore.dev> <19464.patch.f16f4daa5be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19464#discussion_r82901552
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -50,7 +50,7 @@ in
>            if (config.boot.isContainer == false)
>            then
>              # Trust udev when not in the container
> -            [ (subsystemDevice dev) ]
> +            optional (dev != null) (subsystemDevice dev)
>            else
>              # When in the container, check whether the interface is built from other definitions
>              if (hasAttr dev cfg.bridges) ||

what happens in this branch?
