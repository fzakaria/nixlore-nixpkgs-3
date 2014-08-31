From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Pleasant Ruby support
Date: Sun, 31 Aug 2014 19:45:36 +0000
Message-ID: <3491.c53999104@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491#issuecomment-53999104
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @aflatter. I have some comments for bundix but I've put them on the gist.

I've also written a similar tool which I inventively called "nix-bundle". It actually just monkeypatches some of Bundler's internals and runs bundle's main function. Can be found here: https://gist.github.com/joelteon/4238b3afd80c65416478

I like bundix but I currently prefer my solution to yours because it allows the developer to continue maintaining the project without having to invoke bundle separately; with nix-bundle, a nix expression is created as a side-effect of any bundler operations that change your dependencies. This is especially ideal for situations in which you have to work with developers who use plain bundler and not nix on their machines. Thoughts?
