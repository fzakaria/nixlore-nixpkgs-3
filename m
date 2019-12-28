From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: Add enableOnBoot option
Date: Sat, 28 Dec 2019 22:44:55 +0000
Message-ID: <76480.c569456833@nixpkgs.nixlore.dev>
In-Reply-To: <76480@nixpkgs.nixlore.dev>
References: <76480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76480#issuecomment-569456833
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using Docker's terminology for it [docker-containers] would be a bit confusing.

Interesting.

> it uses systemd services.
> Same goes for restart policies, those are systemd's too

Sure, but should a user of this module care about these implementation details?

> it's unambiguous

No it's not. The `OnBoot` suffix indicates that what precedes it is an operation to be performed at system boot time. However, "enable" is not a defined operation on docker containers.

"Enable" *is* used in NixOS (a lot) to define things into existence (or inhibit their existence).

Suppose I have a container for a service that I only run when a certain event happens. Certainly this container has to be "enabled": I want it to be downloaded, held onto by the system and to be ready to run. However, it should not be started on boot, because it's designed to be triggered by my event.
