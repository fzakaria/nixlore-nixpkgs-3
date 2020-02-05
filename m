From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: Don't unconditionally prune images
Date: Wed, 05 Feb 2020 21:30:01 +0000
Message-ID: <79253.rc375518468@nixpkgs.nixlore.dev>
In-Reply-To: <79253.rc375183074@nixpkgs.nixlore.dev>
References: <79253@nixpkgs.nixlore.dev> <79253.rc375183074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79253#discussion_r375518468
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -220,10 +220,9 @@ let
>          ++ map escapeShellArg container.cmd
>        );
>  
> -      ExecStartPre = ["-${pkgs.docker}/bin/docker rm -f ${name}"
> -                      "-${pkgs.docker}/bin/docker image prune -f"] ++

Hmm, good thought.  I had assumed it was done to avoid leaving stale images around when it gets updated but perhaps it had more to do with the image pulling policy.

Kubernetes pods have an `imagePullPolicy` field that you can set to `Always`, `IfNotPresent`, or `Never`.  We could emulate the first two of those easily, but `Never` is harder unless `docker run` has a flag that I haven't seen to do it.

I'll look into this a bit and open another PR to add an option to control pulling at some point.
