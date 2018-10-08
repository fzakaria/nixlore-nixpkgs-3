From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos system-activation: support activation scripts run in a user context
Date: Mon, 08 Oct 2018 16:24:18 +0000
Message-ID: <47898.c427896981@nixpkgs.nixlore.dev>
In-Reply-To: <47898@nixpkgs.nixlore.dev>
References: <47898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47898#issuecomment-427896981
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like putting a lot of disclaimers on this response: I don't speak for anyone else; my feelings won't be hurt if you ignore my suggestions; etc. That said, if I were responsible for this decision, I know what _I_ would do here, and since I got invited into this thread I guess I might as well share?

My major preference here is around having fewer ways to do the same things, and choosing the more general option, when that doesn't significantly impact usability.

Requiring people to use `systemd.user.services` directly has some usability cost, because they need to specify some extra things: `wantedBy` and `serviceConfig.Type = "oneshot"` at least, maybe others. I don't think that's a huge burden, though.

On the other hand, it's more flexible because they can use `before` or `after` to control the ordering of different snippets, or add packages to `$PATH` for a single snippet, or all sorts of other things.

It also doesn't require introducing new NixOS-specific concepts. Instead of saying "we have this notion of a user activation script, here's what that means," you can just say "every logged in user will have this target started in their session when the system configuration changes, do whatever you want with that, here's a link to the relevant systemd documentation if you aren't familiar with it." This feels conceptually simpler to me.

I'd argue that the worst option would be to do _both_. Saying "here's `system.userActivationScripts` as the easy way to do this, but it's implemented in terms of `systemd.user.services` this way and you can do that yourself if you need more flexibility" would mean you don't get the encapsulation you need to be able to change the implementation easily, at which point there's very little benefit over just having people write user service descriptions directly.

One more thought: `configuration.nix(5)` documents options including `restartTriggers` and `restartIfChanged` for `systemd.user.services`, but as far as I can tell there's no implementation for those options for user services, only for system services. Perhaps the best option here is to actually implement those options and just use them instead of a "nixos-activation.target"?

So... do whatever you like with this, but that's my personal feeling on the best direction to go here.
