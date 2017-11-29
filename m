From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonpackages.thrift: 0.9.3 -> 0.10.0
Date: Wed, 29 Nov 2017 17:25:33 +0000
Message-ID: <28507.c347933746@nixpkgs.nixlore.dev>
In-Reply-To: <28507@nixpkgs.nixlore.dev>
References: <28507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28507#issuecomment-347933746
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Does this mean this PR should be closed?

Currently, the situation is a bit of a mess, as there is (latest) `thrift` in top-level (with the python-bindings inside, too), and the (older) `thrift` in `python2Packages`, and it's not really obvious it is like that.

Maybe the python bindings should be split out of the `thrift` top-level package (and moved to `pythonPackages.thrift`), and the old thrift bindings hidden somewhere iside a let-expression or an override, if `thrift_0_9` in pythonPackages is not desired.

The issue in cassandra is tracked here: https://github.com/pycassa/pycassa/issues/245
