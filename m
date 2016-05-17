From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paxmarks aren't applied
Date: Tue, 17 May 2016 05:34:43 +0000
Message-ID: <15492.c219623632@nixpkgs.nixlore.dev>
In-Reply-To: <15492@nixpkgs.nixlore.dev>
References: <15492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15492#issuecomment-219623632
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure how to debug this ... I'm fairly sure the problem is that the `paxmark` stub isn't being replaced by the one defined by `paxctl`'s setup hook.

I'm tempted to replace uses of paxmark with

``` nix
let # syntax highlighting
postFixup = ''
  # ...
'' + optionalString stdenv.isLinux "paxctl -czexm $out/bin/foo";
```

which does work, per my testing.
