From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Thu, 09 Apr 2020 07:36:19 +0000
Message-ID: <78810.c611379412@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-611379412
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > limit the prune to run for 30 mins
>
> It's possible with TimeoutStartSec in the service unit. By default the timeout is infinity for oneshot services, but it's possible to set a value. Also the unit will be considered failed if the timeout is reached.

Well, that's suboptimal.

I'm not sure anymore. From what [I see](https://docs.joinmastodon.org/admin/tootctl/) there's a number of commandline calls for `tootctl media` we might want timer jobs for:

* `tootctl media remove --days <configurable> --concurrency <configurable>`
* `tootctl media remove-orphans`
* `tootctl media refresh`

... and possibly a lot more. I'd rather have this documented cleanly, including examples, in the service documentation or nixos.wiki so that one can decide how and what to do when setting up a mastodon service. That might be a better option than providing a number of preconfigured (albeit configurable) timers in the service definition, IMO.

Just my 2ct.
