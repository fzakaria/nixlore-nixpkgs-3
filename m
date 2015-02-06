From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added mdp-0.93
Date: Fri, 06 Feb 2015 01:55:38 +0000
Message-ID: <6185.c73168114@nixpkgs.nixlore.dev>
In-Reply-To: <6185@nixpkgs.nixlore.dev>
References: <6185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6185#issuecomment-73168114
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Won't work with $(out) because it's a variable, not a shell command.

TL;DR: it will, I tested it :-) The resulting binary is bit-identical.

`makeFlags` isn't passed through the shell. Perhaps you're thinking of `makeFlagsArray`?

To `make`, `$(foo)` is just a plain variable. `$foo` and `${foo}` will also work, but are in IMO even more confusing because they look just like shell variables. At least with `$(foo)`, it's usually obvious that `foo` isn't a command and so no shell can be involved.
