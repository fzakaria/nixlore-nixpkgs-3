From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.14.3 -> 1.15.3 (with revert of module systemd dependencies)
Date: Wed, 04 Sep 2019 20:40:08 +0000
Message-ID: <67563.rc320964667@nixpkgs.nixlore.dev>
In-Reply-To: <67563.patch.d891283aa42d@nixpkgs.nixlore.dev>
References: <67563@nixpkgs.nixlore.dev> <67563.patch.d891283aa42d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67563#discussion_r320964667
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
> @@ -308,56 +294,6 @@ in
>            '';
>            WorkingDirectory = top.dataDir;
>          };
> -        unitConfig.ConditionPathExists = kubeletPaths;
> -      };
> -
> -      systemd.paths.kubelet = {

Note that this didn't do what we probably wanted in the first place.  

This `systemctl start kubelet.service` any time either `PathExists=` or `PathChanged=` is matched.  It does not create a unit that is active for the lifetime of the `kubeletPaths` file.  Think of `.path` unit like `.timer` units.  A `.timer` unit isn't active for the lifetime for when the Calendar clause is active, it is _always_ active and gets pulled in by `timers.target` It merely activates another `.service` unit when the `Calendar` clause is matched.  Similarily,  a `.path` unit is part of `paths.target` and is _always active_ and then Starts a `.service` whenever some conditions changes.  It's a mistake I have made a lot too when first looking at `.path` units. 

Another example is a `.socket` unit. a `.socket` unit is always active (gets pulled in by `sockets.target`) but starts a `.service` whenever activity on a socket occurs.
