From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: add support for recursive dependencies
Date: Fri, 10 Oct 2014 22:02:20 +0000
Message-ID: <4018.c58721953@nixpkgs.nixlore.dev>
In-Reply-To: <4018@nixpkgs.nixlore.dev>
References: <4018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4018#issuecomment-58721953
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman Hmm that's weird, I was expecting it to succeed now, but it could also have something to do with some hidden tricks in npm2nix regarding the interpretation of dependencies that I'm currently not aware of.

Anyway, if your interested and willing to help me out a bit, could you also give the reengineered npm2nix a shot? It's still is testing phase, but it should be usable. The only thing you'll probably notice that it is a lot slower, but so far I think that's the only disadvantage.

I just tried deploying node-sass here with the reengineering version, and the command-line tool seems to run just fine. :)

And the reengineered npm2nix does not deploy the peer dependencies. It just leaves it up to NPM to interpret them and does not seem to let NPM attempt to download anything.
