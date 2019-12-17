From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: Leftover tasks towards unified Python integration tests
Date: Tue, 17 Dec 2019 23:57:45 +0000
Message-ID: <72828.c566803133@nixpkgs.nixlore.dev>
In-Reply-To: <72828@nixpkgs.nixlore.dev>
References: <72828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72828#issuecomment-566803133
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to "forward" attributes as variables in Python, like it is done in derivations? Would it be a good idea? IMHO you would get the best of both worlds ^^

My opinion: It's not so good because it makes things more implicit and less clear when variables appear out of thin air in the Python file.

It's a write-time optimisation at the cost of readability, and I consider readability more important.

I would rather recommend a stand-alone test to be a function that takes arguments (passing them in as a dict via a single parameter, e.g. `env`. is also fine, because it creates lexical clarity).
