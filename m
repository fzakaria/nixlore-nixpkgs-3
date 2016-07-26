From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "phpfpm service: restructured pool configuration"
Date: Tue, 26 Jul 2016 22:08:56 +0000
Message-ID: <17285.c235421264@nixpkgs.nixlore.dev>
In-Reply-To: <17285@nixpkgs.nixlore.dev>
References: <17285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17285#issuecomment-235421264
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor, hello!

I really haven't explained why I changed the service, so let me amend it here.

The only motivation I had is a convenient way to refer to `listen` option (see https://github.com/NixOS/nixpkgs/pull/16132/commits/98e419c0e27dd21e9dee0b915876ea603b833057#diff-7d6c11d6cd8a6fa7d48ba345715508f5R486) and to setup a virtual host, that will work with that phpfpm pool.

Of course the option can be extracted somehow from `extraConfig` but I don't think this is a good way. Moreover this option is mandatory, so it makes a sense to have a separate variable for it.

The next problem: `poolConfigs` is of `attrsOf lines` type, whereas `{listen = ...; extraConfig = ...; }` is of different type. So I took [this PR](https://github.com/NixOS/nixpkgs/pull/15862) as an example and rewrite the service in the way it was merged.

I did check that no service relies on phpfpm, so It won't break things in the repo.
I did check that `tt-rss` works fine with the new service.
I did not give a warning that it will break users' configurations and I'm afraid this caused all the back-and-forth changes.

So, I would like to check the following:
1) closing eyes on breaking changes, is the new structure of `phpfpm` service acceptable?
2) if yes, what is the right way to introduce the changes?
