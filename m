From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a service abstraction layer
Date: Wed, 24 May 2017 17:13:00 +0000
Message-ID: <26067.c303790620@nixpkgs.nixlore.dev>
In-Reply-To: <26067@nixpkgs.nixlore.dev>
References: <26067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26067#issuecomment-303790620
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will join as a user of NixOS services on a a system with NixPkgs kernel but without systemd.

1. In many situations `nixosInstance.config.systemd.services.[name].runner` is a script that can be used to start the service, and the target service management solution can just.
2. In case where service can be convinced to put configs into `/etc/`, `nixosInstance.config.environment.etc.[filename]` gives you the config; the launcher script is usually simple anyway.

Given that we often need to patch the build system to make sure it uses `$PATH` correctly, and that we try to move a lot of configs out of `/etc/`, I expect that upstream `systemd` configs will require an interesting amount of patching. And I think that adding alternative service definitions in this case (maintained by whoever needs them) seems no less reasonable than having multiple `boost` versions in NixPkgs.

I do hope that we could eventually have `service.configs` or something where the configs are kept, because a lot of service definitions do not leave an easy way to access their configs in a simple programmatic way, and I know of no guildelines on how to provide such access in NixOS. I really hope that not being able to list all the configs a service definition generates is not desirable for most services, so such export shouldn't limit desirable improvements, and experience shows that config generation is most of the work anyway unless the service definition is completely trivial.
