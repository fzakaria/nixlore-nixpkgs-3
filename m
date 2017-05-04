From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pulseaudio: enable if sound is enabled
Date: Thu, 04 May 2017 15:31:02 +0000
Message-ID: <25077.c299221426@nixpkgs.nixlore.dev>
In-Reply-To: <25077@nixpkgs.nixlore.dev>
References: <25077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25077#issuecomment-299221426
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnidorah <notifications@github.com> writes:

> @oxij Then there will be a problem: `nixpkgs.config.pulseaudio = false;` is not set anywhere (maybe set it anywhere else? don't know what is an appropriate place for that), so mentioned packages (those that have `pulseaudioSupport = config.pulseaudio or true;`) will still be built for Pulse.

True. But if you suddenly change it to `false` in nixos people will
loose binary caches for those packages, since hydra doesn't care about
`nixpkgs.config`.

I'm all for changing it to `false` by default, but it needs to be a
separate change to nixpkgs that changes all those `or true` to `or
false` or something like that.

On the other hand, if user runs pulseaudio service I see no argument
against setting that option to `true` in the service config. In the
worst case user will get an evaluation error saying they already
declared that option to be something else. Which is good.
