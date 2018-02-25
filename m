From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket: on darwin, use libiconv
Date: Sun, 25 Feb 2018 06:23:00 +0000
Message-ID: <35429.c368286910@nixpkgs.nixlore.dev>
In-Reply-To: <35429@nixpkgs.nixlore.dev>
References: <35429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35429#issuecomment-368286910
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh. What do I do to fix this? I set `build-use-sandbox = relaxed` and reloaded the nix-daemon service, and now I'm getting:

```
building path(s) ‘/nix/store/cs447fnh7r560wgqrsc6qxdpg648cmm9-racket-6.12’
/nix/store/0igxxngigjgfkgg3cw547n92b8bpg6b1-stdenv-darwin/setup: fork: Operation not permitted
```

https://github.com/NixOS/nix/issues/759 seems to say this is a problem that was fixed two years ago. Has it come back or am I doing something wrong?

It may be relevant that `nix-info -m` claims  `- multi-user?: no` when I'm running with `sandbox = relaxed`? Or is that normal?
