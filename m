From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Sun, 29 Nov 2020 16:33:22 +0000
Message-ID: <87661.c735420668@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-735420668
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli 

> IMHO sandboxing needs to happen on a granular, and per-service level

This PR's module does not remove granularity and per-service config in any way. It merely is a way to conveniently set a lot of security-related settings to safer defaults. The user can still opt-out of each one and for each service separately.

> I don't think we should have a generic sandboxing module that hides/groups specific sandboxing properties behind a number, 

By combining these settings behind a number we make security easy: Instead of having to remember each and every one of the security settings you might want to enable, you can just set a single option which configures safe defaults. If the service doesn't work you can still opt-out of the settings that break it. This is a good thing, not a bad thing. In fact, this is kind of what NixOS is based on: Being able to just declare some `enable` option as `true`, influencing a whole bunch of stuff underneath, without the user having to worry about it.

> and potentially breaks services in the feature.

Whether this setting breaks services in the future will be clearly specified, and it comes with reasonable tradeoffs:
- Either you set a specific number, which ensures that the service doesn't break in the future, but it might not use optimal security settings as they become available.
- Or you set `"full"`, which ensures that the services uses all of systemd's available security settings, but that it might break with systemd updates. And this can easily be remediated with a test and/or regular maintenance.

> I don't think we can change the default of that option in any effective manner, or reason about what will change / might break when doing so.

I agree that we may not be able to change the default of this option in the end, but this is a separate matter from this PR and doesn't need to influence the decision of merging it.

> IMHO, we should keep sandboxing and isolating more services, writing release notes on our way (so people know how to migrate / adapt), but I don't think a generic sandboxing module is the right approach.

As seen from the current state of NixOS services, this obviously doesn't work. Most services don't use any security-related settings and are vastly under-restricted, `systemd-analyze security` is mostly red.

We can't expect module authors to know all systemd related security options and hope they enable them all as far as possible. Every time I write a service module I think to myself that while I _could_ look into enabling all the security related settings, it would be a long and tedious process, and it would turn my 4-line service definition into a 30-line service definition, reducing readability and simplicity. So I don't do it.

Similarly, as a NixOS module reviewer, I _could_ ask people to do the same, but who am I to tell people to do something I wouldn't even do myself. And what if they only add 3 security-related settings because they thought it was enough? Should I tell them to look into enabling all available ones? As a NixOS module reviewer, this just won't work well.

The alternative with this PR is to tell people to set `sandbox = 1` and see if it works. If it does then great, you have a service that's reasonably secure. If not you'll get an error hinting at which more specific option needs to be enabled to make it work, which should lead to a working service after a couple iterations.

In essence, this is about being _able_ to default to a secure set of settings for convenience.
