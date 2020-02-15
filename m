From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-containers unit options could use lists
Date: Sat, 15 Feb 2020 17:56:16 +0000
Message-ID: <76620.c586625325@nixpkgs.nixlore.dev>
In-Reply-To: <76620@nixpkgs.nixlore.dev>
References: <76620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76620#issuecomment-586625325
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst `ExecStopPost` is defined for all containers that are created with `docker-containers`, due to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/docker-containers.nix#L232-L237.

In my opinion, the value for `ExecStartPre` should be moved to `preStart` and `ExecStopPost` to `postStop`. These options allow composing. I'll prepare a pull request to fix this when I have a bit of time (I think it will be ready in ~4-5 hours).
