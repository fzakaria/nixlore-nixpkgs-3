From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: Add enableOnBoot option
Date: Mon, 30 Dec 2019 17:21:26 +0000
Message-ID: <76480.c569739546@nixpkgs.nixlore.dev>
In-Reply-To: <76480@nixpkgs.nixlore.dev>
References: <76480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76480#issuecomment-569739546
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Using Docker's terminology for it [docker-containers] would be a bit confusing.
> 
> Interesting.

Don't quote me out of context like that, the sentence only makes sense together with the one preceding it.

> > it uses systemd services.
> > Same goes for restart policies, those are systemd's too
> 
> Sure, but should a user of this module care about these implementation details?

If it directly affects how their configuration option makes their system behave, yes.

It should be documented however.

> > it's unambiguous
> 
> No it's not. The `OnBoot` suffix indicates that what precedes it is an operation to be performed at system boot time. However, "enable" is not a defined operation on docker containers.
> 
> "Enable" _is_ used in NixOS (a lot) to define things into existence (or inhibit their existence).

@danbst's suggestion contains none of those words.

> Suppose I have a container for a service that I only run when a certain event happens. Certainly this container has to be "enabled": I want it to be downloaded, held onto by the system and to be ready to run. However, it should not be started on boot, because it's designed to be triggered by my event.

A container being available to the system is implied when you declare it in your system configuration.
