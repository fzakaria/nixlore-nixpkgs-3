From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.14.3 -> 1.15.3 (with revert of module systemd dependencies)
Date: Thu, 05 Sep 2019 05:29:54 +0000
Message-ID: <67563.rc321079697@nixpkgs.nixlore.dev>
In-Reply-To: <67563.rc320964667@nixpkgs.nixlore.dev>
References: <67563@nixpkgs.nixlore.dev> <67563.rc320964667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67563#discussion_r321079697
X-GitHub-Login: srhb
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

I hadn't even noticed that. Definitely something to keep in mind. That said, I'm not sure we *can* come up with an ordering scheme that's reasonably simple and still works in disparate environments, with all the combinations of daemons we can think of. We'll see. :)
