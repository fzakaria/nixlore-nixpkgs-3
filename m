From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: add all addons
Date: Wed, 21 Sep 2022 16:32:28 +0000
Message-ID: <14671.c1253951257@nixpkgs.nixlore.dev>
In-Reply-To: <14671@nixpkgs.nixlore.dev>
References: <14671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14671#issuecomment-1253951257
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt 

I was perusing xcaddy's code, and this part looks interesting to me:

https://github.com/caddyserver/xcaddy/blob/master/environment.go#L142

It seems to follow a similar strategy to yours, so it might be possible to fetch modules locally and use `xcaddy` to build it without accessing the network.

Though, I see that the implication of the following lines need to be considered:

```
// doing an empty "go get -d" can potentially resolve some
// ambiguities introduced by one of the plugins;
// see https://github.com/caddyserver/xcaddy/pull/92
err = env.execGoGet(ctx, "", "", "", "")
```
