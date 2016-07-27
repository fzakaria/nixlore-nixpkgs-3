From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "phpfpm service: restructured pool configuration"
Date: Wed, 27 Jul 2016 21:17:45 +0000
Message-ID: <17285.c235724061@nixpkgs.nixlore.dev>
In-Reply-To: <17285@nixpkgs.nixlore.dev>
References: <17285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17285#issuecomment-235724061
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor, sorry for rolling in a little while after the main part of discussion, I'll just add my two cents.

First of all,

> Does merging this PR break anything for you?

No, `tt-rss` should work normally unless the one will try to specify a non-standard phpfpm pool. But this is an exotic case, so let's ignore it for now.

> In the end, why not have structured options for everything?

I guess it becomes a common pattern in nixpkgs, when the core parameters of a service are declared as options and the rest ones are specified in `extraConfig` or similar text variable. I followed this idea, but `listen` was the only parameter I needed.

In the new version of the service, the one who wanted another option to be a separate variable, could make a simple patch that would also keep backwards compatibility. This approach would allow us to distribute a workload between developers and avoid maintenance hell as a tricky/rare option can be left in `extraConfig`.

Anyway, this breaks compatibility with the current version of `phpfpm`. If I get a free minute by any chance, I'll try to think about the solution too.
