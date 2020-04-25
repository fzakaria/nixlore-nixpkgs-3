From: "denibertovic" <denibertovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-containers: Rename to virtualisation.oci-containers.containers
Date: Sat, 25 Apr 2020 14:42:56 +0000
Message-ID: <85933.c619389765@nixpkgs.nixlore.dev>
In-Reply-To: <85933@nixpkgs.nixlore.dev>
References: <85933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85933#issuecomment-619389765
X-GitHub-Login: denibertovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have any actual arguments for not using Podman & associated tooling or is this just FUD?

@adisbladis  What kind of a response is that? Why would you imply malice straight away??!
I don't think I need to explain or list, potentially subjective, arguments why I want to use one tech over the other.
That would not be productive.
If this was a discussion about using apache instead of nginx (or the other way around I don't care) would I still need to present valid arguments why I want to be able to keep using my choice of program? I'm just saying
leave it to the user to choose whatever they want to use.

> Fragmentation and the fact that running Docker containers inside systemd units has surprising limitations like being unable to constrain a unit in various ways like ReadWriteDirectories, CPUAccounting, etc, etc.

Not being able to use `ReadWriteDirectories` and `CPUAccouting` is very far from `This means the current Docker container module never really worked in the composable way you'd expect from NixOS.`

I don't need those features for instance. I'm sure there are many users that use various tech in different ways than you and I. That should be encouraged and they should be able to choose that.

>I'm strongly against duplicating the current module under a new podman-containers module as this would be pretty much a carbon-copy of the current module.
>What we could do quite easily is to provide a parameter which docker runtime you'd like to use, then anyone actually wanting to use the Docker daemon for whatever reason could do so.
This parameter should default to podman for above mentioned reasons.

I don't have any particular opinion on how the implementation should go. I'm sure there are various abstractions that could be used to make this not be `a carbon copy`. My point was merely that we should allow users to be able run one or the other. 

I don't think there should be a default though. It should be clear to the user what it is they're "activating". It would be very wrong, as someone pointed out above, if the user ran a container and then did "docker ps" and got zilch.
Nix already has enough bad UX to keep adding to it. Just my 2c.
