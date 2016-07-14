From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: init package
Date: Thu, 14 Jul 2016 15:53:46 +0000
Message-ID: <16959.c232707761@nixpkgs.nixlore.dev>
In-Reply-To: <16959@nixpkgs.nixlore.dev>
References: <16959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16959#issuecomment-232707761
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Our use case is that we standup systems to do testing in various contexts. In one of those contexts, (first pass integration testing) we stand up the system as a set of containers on  build host. The testing system is running as an algorithmic user. Unfortunately, to use containers that user needs passwordless sudo rights to run nixos-container. It gives me the heebie-jeebies to grant sudo to that kind of user in any fashion. To limit our risk, only to that very specific nixos-container command. With nixos-containers as its own package this is fairly trivial to do in the configuration.nix of the build host. 

That is the primary driver for this. Essentially, being able to treat the nixos-container command as I do any other command in nix. The other side of that is that I have functionality that calls 'nixos-container'. Leaving that as an implicit dependency rather than placing it in the dependency list so nix can manage the relationship seems off.
