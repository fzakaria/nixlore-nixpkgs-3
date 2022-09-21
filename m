From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: add all addons
Date: Wed, 21 Sep 2022 20:48:32 +0000
Message-ID: <14671.c1254212373@nixpkgs.nixlore.dev>
In-Reply-To: <14671@nixpkgs.nixlore.dev>
References: <14671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14671#issuecomment-1254212373
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to follow a similar strategy to yours, so it might be possible to fetch modules locally and use xcaddy to build it without accessing the network.

Considering all `xcaddy` does in the end is [this](https://github.com/caddyserver/xcaddy/blob/25c412f1ec1ff8efa1987830d7859d32134a98a8/environment.go#L317-L332) (which is exactly where I took this from), I don't see the benefits of using it.

> Though, I see that the implication of the following lines need to be considered

I'll look into this (see https://github.com/caddyserver/caddy/issues/4331) -- thanks, Go modules.
