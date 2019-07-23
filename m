From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding a Postgres plugin restarts Postgres
Date: Tue, 23 Jul 2019 10:08:39 +0000
Message-ID: <61480.c514145756@nixpkgs.nixlore.dev>
In-Reply-To: <61480@nixpkgs.nixlore.dev>
References: <61480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61480#issuecomment-514145756
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jamessewell unfortunately, this would be left as by-design for now.

There are a few problems, some PG related, some Nix related.
- not every plugin can be added without restart (`shared_preload_libraries`). We want to distinguish "requires restart" event during normal activation, but NixOS doesn't handle this very good now. For example, I don't want PG restarts, but if I have to, I want to be notified. NixOS doesn't notify about this currently
- the design of Nix and NixOS is to be purely functional/atomic, but reloadable PG can only be implemented with some kind of state. Currently, the only place in NixOS which manages state correctly, is `environment.etc`, or `/etc/static` directory. So the implementation should put plugins there and then wrap PG with `NIX_PGLIBDIR=/etc/static/pg-plugins/...`. :/

So stick to restarts for now. I've created meta-issue https://github.com/NixOS/nixpkgs/issues/65296 to track this
