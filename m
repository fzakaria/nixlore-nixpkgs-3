From: "Capt0rr" <Capt0rr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install libgcc on OSX
Date: Mon, 04 Feb 2019 23:25:40 +0000
Message-ID: <55197.c460454460@nixpkgs.nixlore.dev>
In-Reply-To: <55197@nixpkgs.nixlore.dev>
References: <55197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55197#issuecomment-460454460
X-GitHub-Login: Capt0rr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
zsh> nix-env -i libgcc
error: anonymous function at
/nix/store/nrbxkhpq5xbxc0mbiw011nw8z7vzins5-nixpkgs-19.03pre167327.11cf7d6e1ff/nixpkgs/pkgs/development/libraries/gcc/libgcc/default.nix:1:1
called with unexpected argument 'stdenv', at
/nix/store/nrbxkhpq5xbxc0mbiw011nw8z7vzins5-nixpkgs-19.03pre167327.11cf7d6e1ff/nixpkgs/lib/customisation.nix:69:12
```

I'm a n00b at nix but I also tried with: `replaceStdenv = { pkgs }: pkgs.gccStdenv;` but gave similar error.

I just realised I don't actually need this package but I'm happy to keep going for posterity.
