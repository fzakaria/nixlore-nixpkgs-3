From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-containers: Rename to virtualisation.oci-containers.containers
Date: Sat, 25 Apr 2020 13:06:46 +0000
Message-ID: <85933.c619377047@nixpkgs.nixlore.dev>
In-Reply-To: <85933@nixpkgs.nixlore.dev>
References: <85933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85933#issuecomment-619377047
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also agree with @denibertovic  that naming it OCI is not fair.   How about just naming it `podman-containers` ? I also see no reason to drop the `docker-containers` module  for now; though we might want to throw an assertion error when enabling docker and cgroupsv2 at the same time in the future

Having it have a different distinct name; but still be drop-in is valuable and gaves the same benefits without stepping on toes of existing docker users.

Disabling the docker module conditionally when `cgroupsv2` is enabled and giving a assertion message to switch to `podman-containers`  sounds like the best way to solve that issue.

We could at a later stage maybe drop support for docker but I think it's still _very_ early for that.  -1 for changing the module name   +1 for keeping both modules and documenting (through an assertion) that the one is a drop-in replacement for the other.

parameterized NixOS VM tests can make sure the two are in sync
