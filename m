From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] odpic: init at 2.3.2
Date: Fri, 08 Jun 2018 02:48:25 +0000
Message-ID: <41354.c395629382@nixpkgs.nixlore.dev>
In-Reply-To: <41354@nixpkgs.nixlore.dev>
References: <41354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41354#issuecomment-395629382
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

speaking of `stdenv.hostPlatform.extensions.sharedLibrary` and portability:

Took the opportunity to wire darwin support into the oracle-instantclient and odpic drvs in 620c5747f75 and 3ebfb98490f.
@matthewbauer given that's my first darwin contribution, could you have a [closer look](https://github.com/flokli/nixpkgs/commits/oracle-instantclient-darwin)? 

Whats your opinion on the makefile patch for odpi, and what about `fixDarwinDylibNames` not picking up `$out/lib/libodpic.dylib.2.4.0` automatically (as `libodpic.dylib` is a symlink and thus skipped)?

Anyways, with this PR plus above mentioned two commits, I was able to use sqlalchemy to connect to oracle databases from a Mac with Nix installed, too :-)
