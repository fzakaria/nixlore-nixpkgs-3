From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos system-activation: support activation scripts run in a user context
Date: Mon, 08 Oct 2018 01:22:49 +0000
Message-ID: <47898.c427703430@nixpkgs.nixlore.dev>
In-Reply-To: <47898@nixpkgs.nixlore.dev>
References: <47898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47898#issuecomment-427703430
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A target definitely makes more sense than a service. 

```system.userActivationScripts``` is the interface where the systemd unit(s)/target is the implementation. I think it makes sense to keep ```system.userActivationScripts``` as we can then implement it in any way we want.

And thinking a little more about this, how about this:

1. We change the .service to a .target as you suggest
2. Instead of writing out a massive script to be triggered by one unit, we can instead generate a unit per ```system.userActivationScripts``` script and hook that into the target

That will allow us to do granular activation.
