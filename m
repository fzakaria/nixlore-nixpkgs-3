From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `stack setup` fails to compile a sanity check
Date: Tue, 10 Jan 2017 11:07:15 +0000
Message-ID: <21744.c271548293@nixpkgs.nixlore.dev>
In-Reply-To: <21744@nixpkgs.nixlore.dev>
References: <21744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21744#issuecomment-271548293
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, your host system lacks libgmp:

    ld: cannot find -lgmp

The library is available in the Nix shell environment because Nix provides it, but outside of the Nix the library is missing.
