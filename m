From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis: 3.0.7 -> 3.2.2
Date: Sun, 31 Jul 2016 05:43:23 +0000
Message-ID: <17387.c236412218@nixpkgs.nixlore.dev>
In-Reply-To: <17387@nixpkgs.nixlore.dev>
References: <17387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17387#issuecomment-236412218
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the [release notes](http://download.redis.io/redis-stable/00-RELEASENOTES), there is a change in the configuration:

> - The default configuration file now binds to 127.0.0.1.

Previously, redis would listen to all addresses.  The nixos module doesn't override that "bind" flag (by default), so redis would stop listening on all addresses after the upgrade.

We should either change the nixos module to override the "bind" flag by default, or mention the change in the release notes.  I don't know enough about redis to pick the right default behavior.  cc maintainer @berdario
