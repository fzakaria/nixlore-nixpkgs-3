From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QOwnNotes: init at 17.03.08
Date: Wed, 15 Feb 2017 16:17:34 +0000
Message-ID: <22836.c280056748@nixpkgs.nixlore.dev>
In-Reply-To: <22836@nixpkgs.nixlore.dev>
References: <22836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22836#issuecomment-280056748
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system I need to run this like so:
```bash
NIX_PROFILES="/nix/var/nix/profiles/default $HOME/.nix-profile" QOwnNotes
```
to avoid this message:
```bash
QOwnNotes(22546)/default unknown: Cannot mix incompatible Qt library (version 0x50601) with this library (version 0x50602)
Aborted
```

That happens because `/nix/var/nix/profiles/default/bin/` holds an older Qt version.
