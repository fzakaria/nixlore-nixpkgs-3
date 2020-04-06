From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Mon, 06 Apr 2020 15:54:17 +0000
Message-ID: <61923.c609879747@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-609879747
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse If we are talking about reproducibility in the strict sense, then NixOS, being a stateful Linux installation, can't really be reproducible (well, except maybe if special care is taken to ensure that all state is destroyed on activation; I don't think this is easy to achieve). It's not a Docker container which is designed to work statelessly (at least in some common cases).

I'm fully aware of the consequences of the scenario that you described. It's not anything new, it exists on the system level when `mutableUsers = true`, and it's actually kind of expected.

On the other hand, there are properties of the instance that *are* normally preserved during activation, **and** reproduced when deploying the same configuration to a new machine (even if state is different). In many cases, and in this case too, these properties boil down to "the system is running the particular service, and this service is usable". I may be wrong, but having the ability to maintain such invariant properties is one of the strong points of NixOS's declarative configuration system. And with this change, this ability, for this particular case, was lost.
