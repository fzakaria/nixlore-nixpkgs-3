From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bump bundler-head to 1.8.9
Date: Tue, 23 Feb 2016 23:04:59 +0000
Message-ID: <12787.c187955805@nixpkgs.nixlore.dev>
In-Reply-To: <12787@nixpkgs.nixlore.dev>
References: <12787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12787#issuecomment-187955805
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't make a lot of sense to bump bundler-head, which I guess is supposed to track the development version from the bundler master to a version that is even older then the current version of bundler in nixpkgs which is 1.10.5, see https://github.com/phunehehe/nixpkgs/blob/9dbef54378811bf3b95b41b17e3691ed7e428db7/pkgs/development/interpreters/ruby/bundler.nix#L4.

I'm not sure why .git is need but probably to generate version with the commit hash. You could try to fix/patch that if something fails.
