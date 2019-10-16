From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-blackbox-exporter: coercing cfg to path
Date: Wed, 16 Oct 2019 22:17:04 +0000
Message-ID: <71243.c542914357@nixpkgs.nixlore.dev>
In-Reply-To: <71243@nixpkgs.nixlore.dev>
References: <71243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71243#issuecomment-542914357
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@d-goldin fIrst of all, thank you for reporting this issue :+1:

I think that the main issue with silently adding the config to the nix store is when it's done in a scenario with basic auth credentials in the configuration, that should not happen without informing the user. Mentioning this in the option description and maybe even throwing a warning during eval would be enough for my taste.

Regarding the service reload on config change, where the config file is not copied to the store:
As I am not aware of any mechanism that solves this for us (restartTriggers would not pick up on changes here I guess) we might only be able to also mention that manual service restarts on config change are needed when using a config file outside the nix store. I would also prefer an automated solution here if there is any :)

I would therefore propose to do two things:
- throw a warning when the config file is copied to the nix store and mentioning this behaviour in the option description for `configFile` with respect to any potential secrets and the need for rebuilding the system after config changes
- add a switch to allow users to keep the specified `configFile` outside the nix store by disabling the check (e.g. `enableConfigCheck` with default `true`), mentioning the use case and the need for a manual service reload after config changes in its description

I'm happy to hear any suggestions on these proposed changes :)
