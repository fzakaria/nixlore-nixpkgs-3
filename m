From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] chromium: Add optional vaapi hw video decoding support
Date: Wed, 06 Mar 2019 10:57:25 +0000
Message-ID: <56794.c470063875@nixpkgs.nixlore.dev>
In-Reply-To: <56794@nixpkgs.nixlore.dev>
References: <56794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56794#issuecomment-470063875
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's weird, at least libva is resolved and in the right library search path, which is better the current state of my tree.
> I added
> `runtimeDependencies = optional VAAPISupport [ libva ];`
> but the dlopen call is still failing. Would you mind sharing your solution?

Ok, so I had a look at your patch and you dont use the `runtimeDependencies` mechanism which doesn't work in my case but an ad-hoc tweaking of the executable wrapper building. I am gonna try that.
It might be interesting to generalize and abstract that away in the long term to make it reusable.
And fix the documentation of runtineDependencies to actually reflect its actual usage.
