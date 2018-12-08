From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: allow overriding lib
Date: Sat, 08 Dec 2018 23:39:43 +0000
Message-ID: <51109.c445498335@nixpkgs.nixlore.dev>
In-Reply-To: <51109@nixpkgs.nixlore.dev>
References: <51109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51109#issuecomment-445498335
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, after trying to actually use an overridden `nixpkgs/lib` in my setup, I have to say that I'm not happy with it anymore for following reasons:
1. the [above mentioned](https://github.com/NixOS/nixpkgs/pull/51109#issuecomment-445489213) `import <nixpkgs/nixos/../lib>` doesn't look particularly good to me, and I wouldn't like to promote such hacks as the conventional way to do things
2. and more importantly, it's not possible to use just `NIX_PATH=/somepath` anymore, because `nixpkgs/lib` has to be overridden explicitly.

Therefore I'm reverting this PR to the original state again. I'm not sure the implementation is the best possible, but having a separate path like `<nixos-lib>` feels cleaner to me.
