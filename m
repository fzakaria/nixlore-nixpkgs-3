From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "phpfpm service: restructured pool configuration"
Date: Wed, 27 Jul 2016 21:47:07 +0000
Message-ID: <17285.c235731655@nixpkgs.nixlore.dev>
In-Reply-To: <17285@nixpkgs.nixlore.dev>
References: <17285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17285#issuecomment-235731655
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zohl:

> No, tt-rss should work normally unless the one will try to specify a non-standard phpfpm pool. But this is an exotic case, so let's ignore it for now.

To be nitpicky, you don't _have_ to change the phpfpm interface for that use case either (as shown in this PR), but I can understand its appeal. :-)

> I guess it becomes a common pattern in nixpkgs, when the core parameters of a service are declared as options and the rest ones are specified in extraConfig or similar text variable.

True. But several services also have the `configText` option which overrides the generated config from the other NixOS options. I like having both interfaces, because sometimes the structured options are incomplete.

Anyway, I'll merge this then.
